package mmo.ui.control.comboBox
{
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.label.TxtLabel;
   
   public class CmbRender extends ItemRender
   {
      
      private var btnText:TxtLabel;
      
      public var labelField:String;
      
      public function CmbRender()
      {
         super();
         this.btnText = new TxtLabel("");
         this.btnText.x = 5;
         addChild(this.btnText);
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         this.btnText.text = param1[this.labelField];
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         this.btnText.width = param1;
         this.btnText.height = param2;
      }
   }
}

