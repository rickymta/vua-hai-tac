package mmo.ui.control.window
{
   import mmo.ui.control.UISkin;
   
   public class ScaleWindow extends WindowModel
   {
      
      protected var bg:UISkin;
      
      public function ScaleWindow(param1:UISkin)
      {
         this.bg = param1;
         this.addChild(this.bg);
         super();
      }
      
      override public function set width(param1:Number) : void
      {
         this.setSize(param1,this.bg.height);
      }
      
      override public function set height(param1:Number) : void
      {
         this.setSize(this.bg.width,param1);
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         this.bg.setSize(param1,param2);
      }
   }
}

