#!/usr/bin/env python
import matplotlib as mpl
import matplotlib.pyplot as plt
import pandas as pd
import numpy as np
import sys

def check_argv(argv):
    if len(argv) == 0:
        print("need csv file")
        return False
    
    if not isinstance(argv[1], str):
        print("provided argument is not a path")
        return False

def plot_csv(filename):
    df = pd.read_csv(filename)
    plt.bar(x=df['val'], height=df['count'], color='red')
    
    cs = np.cumsum(df['count'])
    cs /= np.max(cs)
    cs *= np.max(df['count'])
    
    plt.plot(df['val'], cs, color='blue')
    plt.show()

if __name__=='__main__':
    if check_argv(sys.argv) is False:
        sys.exit(1)

    plot_csv(sys.argv[1])
