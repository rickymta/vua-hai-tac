package cmodule.encrypt
{
   public function vgl_unlock() : void
   {
      if(Boolean(cmodule.encrypt.gvglbmd) && Boolean(cmodule.encrypt.gvglpixels))
      {
         cmodule.encrypt.gstate.ds.position = cmodule.encrypt.gvglpixels;
         cmodule.encrypt.gvglbmd.setPixels(cmodule.encrypt.gvglbmd.rect,cmodule.encrypt.gstate.ds);
      }
   }
}

