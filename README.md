## Local coding model experiments

### [Render Triangles with wgpu and winit](./4-23-26-10k-triangles) - 4/23/26 - qwen3.6-27b-q3_k_m

  This task is a little tricker than it may seem because almost all code on the internet with these libraries uses older api versions, so pretty much any model will write the wrong version on the first try, will need to inspect the errors, search the docs for api changes, and then correct it. Final message asks it to add animation.

  All user messages (mainly just coaxing it to continue):
  ```
- create a rust project which draws 10k random triangles in a window using wgpu and winit. make sure you used the latest versions of these libraries - wgpu 29.0.1 and winit 0.30.13  
- focus  
- /context  
- hows it going  
- done?  
- hows it going  
- continue  
- try running it  
- triangles are rendering  
- can you make all the triangles animate in circles?  
- done?
```

  <img src="./4-23-26-10k-triangles/10ktriangles.gif" alt="10k triangles animation" />
