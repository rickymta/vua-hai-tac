package cmodule.encrypt
{
   public function regPostStaticInit(param1:Function) : void
   {
      if(!cmodule.encrypt.gpostStaticInits)
      {
         cmodule.encrypt.gpostStaticInits = [];
      }
      cmodule.encrypt.gpostStaticInits.push(param1);
   }
}

