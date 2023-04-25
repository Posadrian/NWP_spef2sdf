#!/usr/bin/env python
# coding: utf-8

# In[6]:


#!/usr/intel/bin/python3.6.3a
import UsrIntel.R1
# In[10]:
import pandas as pd
import sys, getopt , re

from datetime import datetime
now = datetime.now()
print ("now = ",now)

#Ping Ring as input
fpinring = sys.argv[2] 
block = sys.argv[1]
#fpinring = "C:\PYTHON\parmmc_pinring.csv"
#block = "parmmc"    
print(f"Input Pingring is {fpinring}")
sring = pd.read_csv(fpinring)
port = sring['Port']
#dr = sring['Dir']

#fmap = "/nfs/site/disks/home_user/pvijayak/pv_conman/mapping.csv"
#fmap = "\\samba.sc.intel.com\nfs\site\disks\dcsg_0148\pv_conman\mapping.csv"
# Clock mapping is default

#Percent allocation : 30%
in_all = 0.3
out_all = 0.3


#print (sring['Port'])



# In[7]:


#fmap = "C:\PYTHON\mapping.csv"
#Zone15
fmap = "/nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/dmrimh1/mapping.csv"
#fmap = "/nfs/site/disks/xpg_dmrhub_0122/git/spec2sdf_public/dmrhub/mapping.csv"
print(f"Mapping file {fmap}")
smap = pd.read_csv(fmap)
regex = smap['Regex']
clk_map = smap['ClkMap']

#print (regex)
#print (clk_map)


# In[8]:


#Clock CT is default
#Zone15
fclk = "/nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/dmrimh1/clk_map_coll.csv"
#fclk = "/nfs/site/disks/xpg_dmrhub_0122/git/spec2sdf_public/dmrhub/clk_map_coll.csv"
print(f"Clock file {fclk}")

sclk = pd.read_csv(fclk)
sclk = sclk.set_index('#clk')
#sclk = sclk['#clk','period','waive']
clkref = list(sclk.index.values)
#print (clkref)
clkperiod = sclk['period']
clkwave =sclk['wave']
#print ("PV",sclk['period']["xtalclk"],sclk['wave']["xtalclk"])
#print (sclk)


# In[10]:


#SPEC CSV : Module,Port,PortType,Dir,Slack,Delay(ps),RefClock,RefClkEdge,RefClockPin,FeedthruPort,Status,Update,Comment

#output = pd.DataFrame()
output = sring.dropna()
#for reg in regex :
#    print (reg)
#output['Delay(ps)'] = "123"
#output['RefClock'] = "default_clk"

output.insert(0,"Module",block)
output.insert(2,"PortType","data")
output.insert(4,"Slack","-9999")
output.insert(5,"Delay(ps)","123")
output.insert(6,"RefClock","default_clk")
output.insert(7,"RefClkEdge","r")
output.insert(8,"RefClockPin","default_clk")
output.insert(9,"FeedthruPort","NA")
output.insert(10,"Status","NA")
output.insert(11,"Update","NA")
output.insert(12,"Comment","NA")


#hello = clk_map.map(str(re.findall(uclk)))
#output['port'] = port
#output['direction'] = dr
#print (port.interrows())
i = 0
for pname in port:
    j = 0
 #       #print (pname)    
    for reg in smap['Regex']:
        #print ("PV1",pname,reg)
        if re.search(reg,pname):
            #print ("PV2",pname,reg)
            #print (clk_map[j])
            #print (sclk['period'][clk_map[j]])
            output['RefClock'][i] = clk_map[j]
            output['RefClockPin'][i] = clk_map[j]
            if output['Dir'][i] == "in":
                
                if smap['Phase'][j] == "yes":
                    output['Delay(ps)'][i] = in_all * sclk['period'][clk_map[j]] * 0.5
                else:
                    output['Delay(ps)'][i] = in_all * sclk['period'][clk_map[j]]
                    
                
            else:
                if smap['Phase'][j] == "yes":
                    output['Delay(ps)'][i] = out_all * sclk['period'][clk_map[j]] * 0.5
                else:
                    output['Delay(ps)'][i] = out_all * sclk['period'][clk_map[j]]                
            #print (reg,pname,clk_map[j],output.loc[i],sclk['period'][clk_map[j]])
        j = j + 1
    i = i + 1
#print (output)
name = block +"_spec.csv"
print ("Output File is : ",name)
output.to_csv(name, index=False)

