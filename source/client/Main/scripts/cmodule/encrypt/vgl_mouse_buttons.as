package cmodule.encrypt
{
   import flash.display.Stage;
   import flash.events.MouseEvent;
   
   function vgl_mouse_buttons() : int
   {
      var stage:Stage = null;
      if(cmodule.encrypt.vglMouseFirst)
      {
         stage = cmodule.encrypt.gsprite.stage;
         stage.addEventListener(MouseEvent.MOUSE_DOWN,function(param1:MouseEvent):*
         {
            cmodule.encrypt.vglMouseButtons = 1;
         });
         stage.addEventListener(MouseEvent.MOUSE_UP,function(param1:MouseEvent):*
         {
            cmodule.encrypt.vglMouseButtons = 0;
         });
         cmodule.encrypt.vglMouseFirst = false;
      }
      return cmodule.encrypt.vglMouseButtons;
   }
}

