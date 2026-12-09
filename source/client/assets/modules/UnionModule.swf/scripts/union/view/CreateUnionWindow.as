package union.view
{
   import flash.text.TextFormat;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ConfirmInputWindow;
   
   public class CreateUnionWindow extends ConfirmInputWindow
   {
      
      private var info:Label;
      
      public function CreateUnionWindow(param1:Array, param2:Function = null, param3:Function = null, param4:int = 0)
      {
         super(param1[0],param2,param3,1);
         label.setTextFormat(TextFormatLib.format_0xffb932_12px);
         var _loc5_:TextFormat = TextFormatLib.format_0xffb932_12px;
         _loc5_.align = "center";
         this.info = new Label(param1[1],_loc5_,[FilterLib.glow_0x272727],false);
         this.info.x = 37;
         this.info.y = txtinput.y + 25;
         this.info.width = 230;
         this.info.height = 20;
         this.info.mouseEnabled = false;
         this.addChild(this.info);
         txtinput.maxChars = 6;
         txtinput.textFormat = TextFormatLib.format_0xFFFFFF_12px_center2;
         this.okBtn.y = txtinput.y + txtinput.height + 25;
         this.noBtn.y = okBtn.y;
         setSize(300,this.okBtn.y + 40);
      }
   }
}

