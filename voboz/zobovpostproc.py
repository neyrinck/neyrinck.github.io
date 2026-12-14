#################
# post-processing routines for zobov
# Last modified Jan 28, 2008, by Mark Neyrinck

import pylab as M
import numpy as N

def pofr(r):
    """
    Returns a fit to the probability of finding a zone of density
    contrast r in a Poisson particle simulation
    """
    
    # 2D
    #p = M.exp(-(r-1.)*2.6)
    # 3D
    p = M.exp(-(r-1)*5.12-0.8*(r-1)**2.8)
    
    return p

def mostProbableVoidExtents(prefix, extraoutsuffix = '', densthresh = 0.):
    """
    Truncates large voids at their most probable level.  Outputs a
    plot showing the curve of probabilities at each zone-accretion
    event.

    If the program's thinking about joining zones 1 and 2 together,
    for instance, it compares P(1)P(2) to P(1+2), i.e. the probability
    that both zones 1 and 2 arose from Poisson noise to the
    probability that their union arose from Poisson noise.

    densthresh = an optional parameter keeping links between void
    below a certain density, e.g. 0.2.  This can still be necessary to
    halt the growth of the largest void, since the ratio of max to min
    densities can be quite large.

    Outputs: .mpve.void returns an ASCII zone list for each output void
    .mpve.txt returns a file in the same format as .txt
    """
    
    if (densthresh == 0.) :
        densthresh = 1e30
    voidfile = prefix+'.void'
    txtfile = prefix+'.txt'
    mpvevoidfile = prefix+extraoutsuffix+'.mpve.void'
    mpvetxtfile = prefix+extraoutsuffix+'.mpve.txt'

    voidsread = M.load(txtfile,skiprows=2)
    nvoids = len(voidsread[:,0])
    vid = M.zeros(nvoids) # void id
    for v in range(nvoids):
        vid[voidsread[v,1]] = v
    lodens_init = voidsread[vid,3]
    vol_init = voidsread[vid,4]
    np_init = voidsread[vid,5]
    r_init = voidsread[vid,9]

    # Read the .void file
    Fvoid = open(voidfile,'r')
    nvoids = int(Fvoid.readline())
    print nvoids,' voids.'

    colors = ['b','g','r','c','m','y','k']

    mostprobnadd = M.zeros(nvoids)
    r_mpve = 1.*r_init

    for v in range(nvoids):
        print v
        col = colors[v % 7]
        voidnums = (Fvoid.readline()).split()
        pos = 1
        numzonestoadd, r = int(voidnums[pos]), float(voidnums[pos+1])
        score = pofr(r)
        scorelist = [score]
        denslist = [lodens_init[v]]
        rnextlist = [r_init[v]]
        nadds = 0
        
        while (numzonestoadd > 0):
            zonestoadd = M.array(voidnums[pos+2:pos+2+numzonestoadd]).astype(int)

            rnext = float(voidnums[pos+numzonestoadd+3])
            score *= pofr(rnext)/pofr(r)
            for z in zonestoadd:
                score /= pofr(r_init[z])

            dens = lodens_init[v]*r

            if (dens < densthresh):
                rnextlist.append(rnext)
                denslist.append(dens)
                scorelist.append(score)
                nadds += 1

            pos += numzonestoadd+2
            numzonestoadd, r = int(voidnums[pos]), float(voidnums[pos+1])
            #when we write it, r will be the next r


                    
        if (nadds > 0):
            scorearray = M.array(scorelist)
            densarray = M.array(denslist)
            rnextarray = M.array(rnextlist)
            
            mostprobnadd[v] = N.where(scorearray == min(scorearray))[0]
            r_mpve[v] = rnextarray[mostprobnadd[v]]
            M.semilogy(scorearray,col)
            M.semilogy(densarray,col+'--')

    Fvoid.close()
    M.show()

    # Do it again, but save the most-probable void extents; output

    Fvoid = open(voidfile,'r')
    nvoids = int(Fvoid.readline())
    Fmpvevoid = open(mpvevoidfile,'w')
    vol_mpve = 1.*vol_init
    np_mpve = 1*np_init
    nz_mpve = 0*np_init

    Fmpvevoid.write(str(nvoids)+'\n')
    for v in range(nvoids):
        col = colors[v % 7]
        voidnums = (Fvoid.readline()).split()
        pos = 1
        numzonestoadd, r = int(voidnums[pos]), float(voidnums[pos+1])
        zonelist = [v]
        nadds = 0
        
        while (numzonestoadd > 0):
            zonestoadd = M.array(voidnums[pos+2:pos+2+numzonestoadd]).astype(int)
            dens = lodens_init[v]*r

            if (nadds <  mostprobnadd[v]):
                zonelist.extend(zonestoadd)
                vol_mpve[v] += M.sum(vol_init[M.array(zonestoadd)])
                np_mpve[v] += M.sum(np_init[M.array(zonestoadd)])
                nadds += 1
                    
            pos += numzonestoadd+2
            numzonestoadd, r = int(voidnums[pos]), float(voidnums[pos+1])
        nz_mpve[v] = len(zonelist)
        for z in zonelist:
            Fmpvevoid.write(str(z)+' ')
        Fmpvevoid.write('\n')

        print zonelist

    Fvoid.close()
    Fmpvevoid.close()

    #replace the old array for rewriting
    voidsread[vid,6] = 1*nz_mpve
    voidsread[vid,7] = 1.*vol_mpve
    voidsread[vid,8] = 1*np_mpve
    voidsread[vid,9] = 1.*r_mpve
    voidsread[vid,10] = pofr(r_mpve)

    index = (-voidsread[:,9]).argsort()

    nvout = 1
    Fmpvetxt = open(mpvetxtfile,'w')
    for i in index: # index is the output of the sort by prob. threshold
        Fmpvetxt.writelines(str(nvout)+' '+str(int(voidsread[i,1]))+' '+\
                            str(int(voidsread[i,2]))+' '+str(voidsread[i,3])+' '+\
                            str(voidsread[i,4])+' '+str(int(voidsread[i,5]))+' '+\
                            str(int(voidsread[i,6]))+' '+str(voidsread[i,7])+' '+\
                            str(int(voidsread[i,8]))+' '+str(voidsread[i,9])+' '+\
                            str(voidsread[i,10])+'\n')
        nvout += 1
    Fmpvetxt.close()
                                                                     
    

def useRThreshold(prefix, extraoutsuffix = '', densthresh = 0., rthresh = 1.):
    """
    In this method, you set a density-contrast threshold rthresh.  Voids stop accreting
    zones if they encounter another zone with r>rthresh.

    densthresh is an optional parameter below which link densities are constrained.
    """
    
    if (densthresh == 0.) :
        densthresh = 1e30
    voidfile = prefix+'.void'
    txtfile = prefix+'.txt'
    rthreshvoidfile = prefix+extraoutsuffix+'.rthresh.'+str(rthresh)+'.void'
    rthreshtxtfile = prefix+extraoutsuffix+'.rthresh.'+str(rthresh)+'.txt'

    voidsread = M.load(txtfile,skiprows=2)
    nvoids = len(voidsread[:,0])
    vid = M.zeros(nvoids) # void id
    for v in range(nvoids):
        vid[voidsread[v,1]] = v
    lodens_init = voidsread[vid,3]
    vol_init = voidsread[vid,4]
    np_init = voidsread[vid,5]
    r_init = voidsread[vid,9]

    # Read the .void file

    r_rthresh = 0.*r_init
    vol_rthresh = 1.*vol_init
    np_rthresh = 1*np_init
    nz_rthresh = 0*np_init
    
    Fvoid = open(voidfile,'r')
    nvoids = int(Fvoid.readline())
    Frthreshvoid = open(rthreshvoidfile,'w')

    print nvoids,' voids.'


    for v in range(nvoids):
        voidnums = (Fvoid.readline()).split()
        pos = 1
        numzonestoadd, r = int(voidnums[pos]), float(voidnums[pos+1])
        nadds = 0
        if (r_init[v] > rthresh):
            zonelist = [v]
            r_rthresh[v] = r_init[v] #set it to its original value
        else:
            zonelist = []
        
        while (numzonestoadd > 0):
            zonestoadd = M.array(voidnums[pos+2:pos+2+numzonestoadd]).astype(int)
            dens = lodens_init[v]*r
            rnext = float(voidnums[pos+numzonestoadd+3])
            if (r_rthresh[v] == r_init[v]):
                # If it's eligible for growing, butwe haven't already quit adding zones
                if ((max(r_init[zonestoadd]) > rthresh) or (dens > densthresh)):
                    r_rthresh[v] = r
                    print 'r of ',max(r_init[zonestoadd]),' found; stopping accretion'
                else:
                    zonelist.extend(zonestoadd)
                    vol_rthresh[v] += M.sum(vol_init[M.array(zonestoadd)])
                    np_rthresh[v] += M.sum(np_init[M.array(zonestoadd)])

            pos += numzonestoadd+2
            numzonestoadd, r = int(voidnums[pos]), float(voidnums[pos+1])

        if (r_init[v] >= rthresh):
            for z in zonelist:
                Frthreshvoid.write(str(z)+' ')
            Frthreshvoid.write('\n')

            nz_rthresh[v] = len(zonelist)
            print zonelist

    Fvoid.close()
    Frthreshvoid.close()

    print 'voidsread:',voidsread[vid,9]

    #replace the old array for rewriting
    voidsread[vid,6] = 1*nz_rthresh
    voidsread[vid,7] = 1.*vol_rthresh
    voidsread[vid,8] = 1*np_rthresh
    voidsread[vid,9] = 1.*r_rthresh
    voidsread[vid,10] = pofr(r_rthresh)

    
    index = (-voidsread[:,9]).argsort()

    nvout = 1
    Frthreshtxt = open(rthreshtxtfile,'w')
    for i in index: # index is the output of the sort by prob. threshold
        if (r_rthresh[int(voidsread[i,1])] > 0.):
            Frthreshtxt.writelines(str(nvout)+' '+str(int(voidsread[i,1]))+' '+\
                            str(int(voidsread[i,2]))+' '+str(voidsread[i,3])+' '+\
                            str(voidsread[i,4])+' '+str(int(voidsread[i,5]))+' '+\
                            str(int(voidsread[i,6]))+' '+str(voidsread[i,7])+' '+\
                            str(int(voidsread[i,8]))+' '+str(voidsread[i,9])+' '+\
                            str(voidsread[i,10])+'\n')
            nvout += 1
    Frthreshtxt.close()
