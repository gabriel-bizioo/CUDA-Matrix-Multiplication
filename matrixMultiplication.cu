#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <float.h>

#include "chrono.c"

__global__ void
matrixMultiply(float *M, float *N, float *P) {

    unsigned int bidx = blockIdx.x;
    unsigned int bidy = blockIdx.y;
    unsigned int blockWidth= blockDim.x;
    unsigned int blockHeight= blockDim.y;
    unsigned int tidx = threadIdx.x;
    unsigned int tidy = threadIdx.y;

    extern __shared__ float shm_M[blockWidth][blockHeight];
    extern __shared__ float shm_N[blockWidth][blockHeight];

    unsigned int blockRow = bidy * blockHeight;
    unsigned int blockCol = bidx * blockWidth;


    for(int i = 0; i < blockwidth; ++i) {

        //Load tile into shared memory
        shm_M[tidx][tidy] = M[i * blockRow * blockWidth + tidx];
        shm_N[tidx][tidy] = N[(i * blockHeight + tdy) * blockWidth + blockCol];
        __syncthreads();

        float sum = 0;
        for(int j = 0; j < blockHeight; ++j)
            sum += shm_M[tidy][j] * shm_N[j][tidx];


    }




}
