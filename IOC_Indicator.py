#!/usr/bin/env python
# coding: utf-8

# In[20]:


#!/usr/intel/bin/python3.6.3a
import UsrIntel.R1
import pandas as pd
import sys, getopt , re , glob ,json ,csv
import os
import itertools, operator
from ast import Pass
from tempfile import TemporaryFile
import getpass
# https://www.geeksforgeeks.org/defaultdict-in-python/
from collections import defaultdict
import math
from tabulate import tabulate
import argparse

##########################################################


# Make an arg parser
# https://stackoverflow.com/questions/11713006/elegant-command-line-argument-parsing-for-pyqt


args = argparse.ArgumentParser(
	prog = 'IOC_Indicator.py',
	description = 'Generated Indicators for the IOC constraints generated')
#args.add_argument('-dioc', '--vrf_csv', action='store')
args.add_argument('-dioc', action='store' , type=str , help = 'Required input : directory with IOC with format <block>_io_constraints.tcl')
args.add_argument('-clk' , action='store' , type=str , help = 'optional input : Clock params file')
args.add_argument('-block' , action='store' , type=str , help = 'optional input : Top level block name')
args.add_argument('-dop' , action='store' , type=str , help = 'optional input : output directory , if not defined will be same as the constraints directory')

#parsed_args , unparsed_args = args.parse_known_args()

inputs = args.parse_args()

diop = inputs.dioc 
directories = diop

clk = inputs.clk
if inputs.dop is not None:
    directories = inputs.dop
block = inputs.block

print (diop)

print(directories)

print(os.path.isdir(directories))

if (directories is None) or (os.path.isdir(directories) is False):
    print('Correct input IOC directory information need \n')
    exit()

top = "dmrc10x6"

clkfile = ""



if clk is None:
    print('[WARNING]: No clock collateral given by User\n')
    if block is not None:
        print('[INFO]: Top block info given:' + block + '\n')
        clkfile = os.getenv('ward') + '/runs/' + block + '/' + os.getenv('tech') + '/release/latest/clock_collateral/' + block + '_clock_params_func.nom.TT_100.tttt.tcl'
        if os.path.isfile(clkfile):
            print('[INFO]: Found clock param in ward will use this ' + clkfile + '\n' )
        else:
            print('[WARNING]: Could not find the clock param file in local ward '+ clkfile + ' does not exist \n')
            clkfile = os.getenv('PROJ_ARCHIVE') + '/arc/' + block + '/clock_collateral/PV_' + os.getenv('PROJECT').upper() + os.getenv('STEPPING').upper() + '_' + os.getenv('MILESTONE').upper() + '_CV/' + block + '_clock_params_func.nom.TT_100.tttt.tcl'
            if os.path.isfile(clkfile):
                print('[INFO] Found clock param in Archive will use this ' + clkfile + '\n')
            else:
                print('[WARNING]: Could not find the clock param file in block archive '+ clkfile + ' does not exist \n')
                clkfile = os.getenv('PROJ_ARCHIVE') + '/arc/' + top + '/clock_collateral/PV_' + os.getenv('PROJECT').upper() + os.getenv('STEPPING').upper() + '_' + os.getenv('MILESTONE').upper() + '_CV/' + top + '_clock_params_func.nom.TT_100.tttt.tcl'
                if os.path.isfile(clkfile):
                    print('[INFO] Found clock param in Archive of top level will use this ' + clkfile + '\n')
                else:
                    print('[ERROR]: Could not find any clock collateral file (default: ' +clkfile +'). Please input one\n')
                    exit()
    else:
        print(top)

        clkfile = os.getenv('PROJ_ARCHIVE') + '/arc/' + top + '/clock_collateral/PV_' + os.getenv('PROJECT').upper() + os.getenv('STEPPING').upper() + '_' + os.getenv('MILESTONE').upper() + '_CV/' + top + '_clock_params_func.nom.TT_100.tttt.tcl'
        print(clkfile)
        if os.path.isfile(clkfile):
            print('[INFO] Found clock param in Archive of top level will use this ' + clkfile + '\n')
        else:
            print('[ERROR]: Could not find any clock collateral file . Please input one\n')
            exit()
            
else:
    clkfile = clk
    if os.path.isfile(clkfile):
        print('[INFO]: Using  clock collateral given by User: ' + clkfile +'\n' )
    else:
        if block is not None: 
            clkfile = os.getenv('ward') + '/runs/' + block + '/' + os.getenv('tech') + '/release/latest/clock_collateral/' + block + '_clock_params_func.nom.TT_100.tttt.tcl'
            if os.path.isfile(clkfile):
                print('[INFO]: Found clock param in ward will use this ' + clkfile + '\n' )
            else:
    	        print('[WARNING]: Could not find the clock param file in local ward '+ clkfile + ' does not exist \n')
    	        clkfile = os.getenv('PROJ_ARCHIVE') + '/arc/' + block + '/clock_collateral/PV_' + os.getenv('PROJECT').upper() + os.getenv('STEPPING').upper() + '_' + os.getenv('MILESTONE').upper() + '_CV/' + block + '_clock_params_func.nom.TT_100.tttt.tcl'
    	        if os.path.isfile(clkfile):
    	            print('[INFO] Found clock param in block Archive will use this ' + clkfile + '\n')
    	        else:
    	            print('[WARNING]: Could not find the clock param file in block archive '+ clkfile + ' does not exist \n')
    	            clkfile = os.getenv('PROJ_ARCHIVE') + '/arc/' + top + '/clock_collateral/PV_' + os.getenv('PROJECT').upper() + os.getenv('STEPPING').upper() + '_' + os.getenv('MILESTONE').upper() + '_CV/' + block + '_clock_params_func.nom.TT_100.tttt.tcl'
    	            if os.path.isfile(clkfile):
    	                print('[INFO] Found clock param in Archive of top level will use this ' + clkfile + '\n')
    	            else:
    	                print('[ERROR]: Could not find any clock collateral file . Please input one\n')
    	                exit()
        else:
    	    clkfile = os.getenv('PROJ_ARCHIVE') + '/arc/' + top + '/clock_collateral/PV_' + os.getenv('PROJECT').upper() + os.getenv('STEPPING').upper() + '_' + os.getenv('MILESTONE').upper() + '_CV/' + block + '_clock_params_func.nom.TT_100.tttt.tcl'
    	    if os.path.isfile(clkfile):
    	        print('[INFO] Found clock param in Archive of top level will use this ' + clkfile + '\n')
    	    else:
    	        print('[ERROR]: Could not find any clock collateral file . Please input one\n')
    	        exit()
    
        



#exit()


########################################


############# Date

from datetime import datetime
now = datetime.now()
WW = now.strftime("%y")+"WW"+now.strftime("%U")+"_"+now.strftime("%w")
print ("now = ",now , WW)

########################################


#### List sorting uniq

if sys.hexversion < 0x03000000:
    mapper= itertools.imap # 2.4 ≤ Python < 3
else:
    mapper= map # Python ≥ 3

def sort_uniq(sequence):
    return mapper(
        operator.itemgetter(0),
        itertools.groupby(sorted(sequence)))

################################




#directories = sys.argv[1]
#directories = "C:\PYTHON\IOC_INDICATOR"
entries = os.listdir(diop)

#print (entries)

debug = 0
Unconstrained = {}
Defclk= {}
Uncdefclk = {}
Impossible= {}
imp = 0.7

if debug == 1:
    output = open(os.path.join(directories,'debug_output.log'),"w")

    

mcp = open(os.path.join(directories,'mcp.log'),"w")
log = open(os.path.join(directories,'justlog.log'),"w")


rpt = "Indicator_"+WW+'.rpt'
#clk = "cpu_tile_clock_params_func.nom.TT_100.tttt.tcl"

#print(rpt)
report = open(os.path.join(directories,rpt),'w')

clkparam = {}


############# Reading Cycle Time info 

if os.path.isfile(clkfile):
    with open(clkfile,'r') as cfile:
        log.write('Parsing through  ' + clkfile + '\n\n')
        for line in cfile:
            if re.match('\s*\r?\n',line):
                continue
            if ('periodCache' in line):
                clkname = re.findall('set periodCache\((.+?)\) \d+',line)
                clkperiod = re.findall('set periodCache\(.+?\) (\d+)',line)
                clkparam[clkname[0]] = float(clkperiod[0])
                #clkname = clklist[0]
                
                #print(hi)
    log.write(str(clkparam)+ '\n\n')
    cfile.close()

##################################################################################


for fioc in entries:
    if os.path.isfile(os.path.join(diop,fioc)):
        # [PV]: Check the extensions once we have defined corners
        if fioc.endswith('_io_constraints.tcl'):
            #print(directories,fioc,os.path.join(directories,fioc))
            with open(os.path.join(diop,fioc),'r') as file:
                type1 = "default_st"
                para = ""
                port = ""
                Indicator = {}
                blk = re.findall('(.+)_io_constraints.tcl',fioc)
                block = blk[0]

                log.write('Parsing through ' + os.path.join(directories,fioc)+'\n')
                
                #print(block)
                #Output Files
                opjson = block + '_port.json'
                opcsv = block + '_port.csv'
                
                
                if debug == 1:
                    output.write(block + '\n')
                mcp.write('#[INFO]: MCPs in '+block + '\n')
                fopjson = open(os.path.join(directories,opjson),'w')
                fopcsv = open(os.path.join(directories,opcsv),'w')
                #op = pd.DataFrame()
                

###############Skip Empty Line                
                for line in file:
                    if re.match('\s*\r?\n',line):
                        continue

################### a Para starts with a comment either default/spec/hardcoded 
############# below whenever we are handling para we have to keep in mind it is n-1 so be careful of transition 
# Constraints in orfer 1) default 2)Spec/Vrf 3) Hard Coded
                    if line.startswith('#'):

        
####################### Default Info
                        if ('DEFAULT Spec Information' in line):
                            if debug == 1 :
                                output.write(type1 + '\n')
                                output.write(para)
                            
                            portlist = list(sort_uniq(re.findall('get_ports {(.+)}',para)))
                            clocklist = list(sort_uniq(re.findall('-clock (.+?) ',para)))
                            clk = clocklist[0]
                            const = list(sort_uniq(re.findall('-clock .+? ([-]*\d+[.]*\d*)',para)))
                            #log.write('B4 Constraint:'  + str(const) + '\n')
                            const.sort(reverse = True)
                            phase = "rise"
                            if '-clock_fall' in para:
                                phase = "fall"
                            #log.write('After Constraint:' + str(const) + '\n')
                            #log.write('Constraint:' + str(const_sort) + ' ' + str(const) + '\n')
                            
                            if not portlist:
                                log.write('\n[ERROR]: this was not processed in ' + os.path.join(directories,fioc) + '\n' + para + '\n')
                                para = ""
                                type1= "default"
                                continue
                                
                            port = portlist[0]
                            if not Indicator.__contains__(port):
                                Indicator[port] = {}
                                Indicator[port]['clock'] = clocklist
                                Indicator[port][clk] = {}                                
                                Indicator[port][clk]['const'] = list(const)
                                Indicator[port]['type'] = type1
                                #Indicator[port]['clock'].append('check_clk')
                                Indicator[port][clk]['mcp'] = "no"
                                Indicator[port][clk]['phase'] = phase
                            
                            if debug == 1 :
                                output.write(port + '\n')
                                output.write(str(Indicator[port]) + '\n')
                            
                            type1 == "default"
                            #print(para)
                            para = line
                        
##################### VRF Info                        
                        elif ('# Spec Information:' in line) :
                            if debug == 1 :
                                output.write(type1 + '\n')
                                output.write(para)
                                
                            portlist = re.findall('get_ports {(.+)}',para)                                                        
                            clocklist = list(sort_uniq(re.findall('-clock (.+?) ',para)))
                            clk = clocklist[0]
                            const = list(sort_uniq(re.findall('-clock .+? ([-]*\d+[.]*\d*)',para)))
                            const.sort(reverse = True)
                            phase = "rise"
                            if '-clock_fall' in para:
                                phase = "fall"
                            
                            if not portlist:
                                log.write('\n[ERROR]: this was not processed in ' + os.path.join(directories,fioc) + '\n' + para + '\n')
                                para = ""
                                type1 = 'vrf'
                                continue
                                
                            port = portlist[0]
                            if not Indicator.__contains__(port):
                                Indicator[port] = {}
                                Indicator[port][clk] = {}
                                Indicator[port]['clock'] = []

                            if re.search('add_delay',para) and type1 == "vrf" :
                                if clk not in Indicator[port]['clock']:
                                    Indicator[port][clk] = {}
                                    Indicator[port][clk]['const'] = list(const)
                                    
                                Indicator[port]['clock'].extend(clocklist)
                                
                                if  Indicator[port][clk] is None:
                                    Indicator[port][clk]['const'] = list(const)
                                else:
                                    log.write('block:'+ block + 'Port:'+ port + 'indicator' + str(Indicator[port]) + 'Constraint:'+ str(const)+'\n')
                                    Indicator[port][clk]['const'].extend(const)
                                    test = list(sort_uniq(Indicator[port][clk]['const']))
                                    test.sort(reverse = True)
                                    Indicator[port][clk]['const'] = test
                                    log.write('block:'+ block + 'Port:'+ port + 'indicator' + str(Indicator[port]) + 'Constraint:'+ str(const)+'\n')

                                
                                test = list(sort_uniq(Indicator[port]['clock']))
                                Indicator[port]['clock'] = test
                            
                            ## This is the transition between default to Vrf Spec section
                            elif type1 == "default":
                                
                                Indicator[port]['clock'] = clocklist
                                Indicator[port][clk] = {}
                                Indicator[port][clk]['const'] = list(const)
                             
                            else:
                                Indicator[port]['clock'] = clocklist
                                Indicator[port][clk] = {}
                                Indicator[port][clk]['const'] = list(const)
                                
                            Indicator[port][clk]['mcp'] = "no"
                            Indicator[port][clk]['phase'] = phase
                            Indicator[port]['type'] = type1

                                
                            #print (port[0])

                            if ('set_multicycle_path' in para):
                                mcp.write(para)
                                Indicator[port][clk]['mcp'] = "yes"
                            if debug == 1 :
                                output.write(port + '\n')
                                output.write(str(Indicator[port]) + '\n')
                            

                            type1 = "vrf"
                            
                            #print(para)
                            para = line
                        
#########################Hard Coded Constraints                        
                        elif ('Hard-Coded Constraint' in line) :
                            if debug == 1 :
                                output.write(type1 + '\n')
                                output.write(para)
                            
                            portlist = re.findall('get_ports {(.+)}',para)
                            clocklist = list(sort_uniq(re.findall('-clock (.+?) ',para)))
                            clk = clocklist[0]
                            const = list(sort_uniq(re.findall('-clock .+? ([-]*\d+[.]*\d*)',para)))
                            const.sort()
                            phase = "rise"
                            if '-clock_fall' in para:
                                phase = "fall"
 
                            
                            if not portlist:
                                log.write('\n[ERROR]: this was not processed in ' + os.path.join(directories,fioc) + '\n' + para + '\n')
                                para = ""
                                continue
                                
                            port = portlist[0]
                            if not Indicator.__contains__(port):
                                Indicator[port] = {}
                                Indicator[port]['clock'] = []
                                Indicator[port][clk] = {}
                            
                            Indicator[port]['type'] = type1
                            
                            if type1 == "vrf":
                                
                                
                                if re.search('add_delay',para):
                                    
                                    if clk not in Indicator[port]['clock']:
                                        Indicator[port][clk] = {}
                                        Indicator[port][clk]['const'] = list(const)
                                    
                                    Indicator[port]['clock'].extend(clocklist)
                                    test = list(sort_uniq(Indicator[port]['clock']))
                                    Indicator[port]['clock'] = test
                                    
                                    if  Indicator[port][clk] is None:
                                        Indicator[port][clk]['const'] = list(const)
                                    else:
                                        log.write('block:'+ block + 'Port:'+ port + 'indicator' + str(Indicator[port]) + 'Constraint:'+ str(const)+'\n')
                                        Indicator[port][clk]['const'].extend(const)
                                        test = list(sort_uniq(Indicator[port][clk]['const']))
                                        test.sort(reverse = True)
                                        Indicator[port][clk]['const'] = test
                                        log.write('block:'+ block + 'Port:'+ port + 'indicator' + str(Indicator[port]) + 'Constraint:'+ str(const)+'\n')

                                else:
                                    Indicator[port]['clock'] = clocklist
                                    Indicator[port][clk] = {}
                                    Indicator[port][clk]['const'] = const                                    
                                
                            else:
                                Indicator[port]['clock'] = clocklist
                                #print(port,clk,const)
                                #update for prev cond
                                Indicator[port][clk] = {}
                                Indicator[port][clk]['const'] = const
                                #Indicator[port][clk]['mcp'] = "no"
                            
                            Indicator[port][clk]['phase'] = phase
                            if ('set_multicycle_path' in para):
                                mcp.write(para + '\n')
                                Indicator[port][clk]['mcp'] = "yes"
                            else:
                                Indicator[port][clk]['mcp'] = "no"

                            
                            if debug == 1 :
                                output.write(port + '\n')
                                output.write(str(Indicator[port]) + '\n')
                                
                            type1 = "hard_coded"
                            para = line
                            
                    elif ('put_delay' in line):
                        para += line
                    
                    elif ('set_multicycle_path' in line):
                        para += line
                    
                    elif ('create_clock' in line):
                        clkname = re.findall('-name (.+?) ',line)
                        clkperiod = re.findall('-period (.+?) ',line)
                        if not clkperiod:
                            #if clock period has variables defined coming from clock collateral so skip
                            continue
                        clkparam[str(clkname[0])] = float(clkperiod[0])
                
                
                if debug == 1 :
                    output.write(para + '\n')
                
                #last constraint para
                portlist = re.findall('get_ports {(.+)}',para)
                clocklist = list(sort_uniq(re.findall('-clock (.+?) ',para)))
                clk = clocklist[0]
                const = list(sort_uniq(re.findall('-clock .+? ([-]*\d+[.]*\d*)',para)))
                phase = "rise"
                if '-clock_fall' in para:
                    phase = "fall"
                
                if not portlist:
                    log.write('[ERROR]this was not processed \n' + para + '\n')
                    para = ""
                    #type1 = 'hard_coded'
                    continue
                                
                port = portlist[0]
                if not Indicator.__contains__(port):
                    Indicator[port] = {}
                    Indicator[port]['clock'] = []
                    Indicator[port][clk] = {}
                
                Indicator[port]['type'] = type1
                #Indicator[port]['clock'] = clocklist
                
                
               
                if type1 == "vrf":
                    if re.search('add_delay',para):
                        if clk not in Indicator[port]['clock']:
                            Indicator[port][clk] = {}
                            Indicator[port][clk]['const'] = list(const)
                                    
                        Indicator[port]['clock'].extend(clocklist)
                        test = list(sort_uniq(Indicator[port]['clock']))
                        Indicator[port]['clock'] = test
                                    
                        if  Indicator[port][clk] is None:
                            Indicator[port][clk]['const'] = list(const)
                        else:
                            #log.write('block:'+ block + 'Port:'+ port + 'indicator' + str(Indicator[port]) + 'Constraint:'+ str(const)+'\n')
                            Indicator[port][clk]['const'].extend(const)
                            test = list(sort_uniq(Indicator[port][clk]['const']))
                            test.sort(reverse = True)
                            Indicator[port][clk]['const'] = test
                            log.write('block:'+ block + 'Port:'+ port + 'indicator' + str(Indicator[port]) + 'Constraint:'+ str(const)+'\n')

                    else:
                        Indicator[port]['clock'] = clocklist
                        Indicator[port][clk] = {}
                        Indicator[port][clk]['const'] = const                                    
                
                ##### if not vrf the ioc has either only all defaults or it is hard coded                
                else:
                    
                    Indicator[port]['clock'] = clocklist
                    Indicator[port][clk] = {}
                    Indicator[port][clk]['const'] = const
      
                Indicator[port][clk]['phase'] = phase
                Indicator[port][clk]['mcp'] = "no"
                if ('set_multicycle_path' in para):
                    mcp.write(para + '\n')
                    Indicator[port][clk]['mcp'] = "yes"
 
                            
                
                
                if debug == 1 :
                    output.write(port + '\n')
                    output.write(str(Indicator[port]) + '\n')        
                

                
##############################################################################
###############Output Report and CSV files per block #########################                
                
                
                Unconstrained[block] = 0
                Defclk[block]= 0
                Uncdefclk[block] = 0
                Impossible[block] = 0
                
                opimp = block + '_impossible.rpt'
                opunc = block + '_unconstrained.rpt'
                opdef = block + '_defclk.rpt'
                opcsv = block + '_port.csv'
                
                
                
                fopcsv = open(os.path.join(directories,opcsv),'w')
                fopcsv.write('#Block,Port,Clock,Constraint,Type,MCP,phase\n')

                fopimp = open(os.path.join(directories,opimp),'w')
                fopimp.write('#Block,Port,Clock,Constraint,phase\n')

                fopunc = open(os.path.join(directories,opunc),'w')
                fopunc.write('#Block,Port,DefClock,DefConstraint\n')
                
                fopdef = open(os.path.join(directories,opdef),'w')
                fopdef.write('#Block,Port,type\n')

                
                for key in Indicator:
                    for field in Indicator[key]:
                        if field == "clock":
                            for clk in Indicator[key]['clock']:
                                print(key,Indicator[key])
                                if  Indicator[key][clk] is not None:
                                    test = str(Indicator[key][clk]['const']).replace(', ',':')
                                    fopcsv.write(block + ',' + key + ',' + clk + ',' + test + ',' + Indicator[key]['type'] + ',' +  Indicator[key][clk]['mcp'] + ','+Indicator[key][clk]['phase'] + '\n')
                                    ph = 1
                                    if Indicator[key][clk]['phase'] == 'fall':
                                        ph = 0.5
                                    #log.write(Indicator[key][clk]['const'][0]+'\n')
                                    if float(Indicator[key][clk]['const'][0]) > (imp * clkparam[clk] * ph) and Indicator[key][clk]['mcp'] == 'no':
                                        #log.write(' block '+block +' port '+key+' clk '+ clk + ' imp const: ' + str(impconst) +'\n')
                                        Impossible[block] += 1
                                        fopimp.write(block + ',' + key + ',' + clk + ',' + test + ',' +Indicator[key][clk]['phase'] + '\n')
                                    
                                    if Indicator[key]['type'] == "default":
                                        Unconstrained[block] += 1
                                        fopunc.write(block + ',' + key + ',' + clk + ',' + test + '\n')
                                        if clk == 'default_clk':
                                            Uncdefclk[block] += 1
                                    if clk == 'default_clk':
                                        Defclk[block] += 1
                                        fopdef.write(block + ',' + key + ',' + str(Indicator[key]['type']) + '\n')
                                    
                                    
                            
                            

                if debug == 1:
                    print ('Unconstrained',Unconstrained)
                    print ('Constrained on default_clk',Defclk)
                    print ('Uconstrained on default_clk',Uncdefclk)                 

                    
                fopimp.close()
                fopunc.close()
                fopdef.close()
                fopcsv.close()

                

                
###########################################################################

                #Output indicator as JSON
                fopjson.write(json.dumps(Indicator,indent=2))
                fopjson.close()

###################################################################################
#### Complete report generation

report.write("########## Unconstrained Port Report ################\n\n")        

list_of_strings = [ f'{key}\t:\t{Unconstrained[key]}' for key in Unconstrained ]
[report.write(f'{st}\n') for st in list_of_strings ]

report.write("\n\n########## Unconstrained Port on default_clk Report ################\n\n")        

list_of_strings = [ f'{key}\t:\t{Uncdefclk[key]}' for key in Uncdefclk ]
[report.write(f'{st}\n') for st in list_of_strings ]

report.write("\n\n########## Constrained Port on only default_clk Report ################\n\n")        

list_of_strings = [ f'{key}\t:\t{Defclk[key]}' for key in Defclk ]
[report.write(f'{st}\n') for st in list_of_strings ]

report.write("\n\n########## Impossible Constraints Report ################\n\n")        
list_of_strings = [ f'{key}\t:\t{Impossible[key]}' for key in Impossible ]
[report.write(f'{st}\n') for st in list_of_strings ]



if debug == 1:
    output.close()
mcp.close()
log.close()
report.close()


print('Indicator Generation Done in ' + directories )
        
#############################################################



# In[ ]:




