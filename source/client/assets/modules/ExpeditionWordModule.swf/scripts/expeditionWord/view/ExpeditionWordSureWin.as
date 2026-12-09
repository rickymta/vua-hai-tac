package expeditionWord.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ExpeditionWordSureWin extends PopUpWindow
   {
      
      public static const NAME:String = "ExpeditionWordSureWin";
      
      protected var label:Label = new Label("",TextFormatLib.format_0xFFB932_12px);
      
      protected var okBtn:Button = new Button(Globalization.getString("expeditionWorld.34"),null,70,UIManager.getMultiUISkin("button_big"));
      
      protected var noBtn:Button = new Button(Globalization.getString("expeditionWorld.35"),null,70,UIManager.getMultiUISkin("button_big"));
      
      private var okFn:Function;
      
      private var noFn:Function;
      
      private var textBg:UISkin = UIManager.getUISkin("pane_bg_light");
      
      private var level:int;
      
      public function ExpeditionWordSureWin()
      {
         this.allowDrag = true;
         this.textBg.x = 8;
         this.textBg.y = 35;
         this.label.multiline = true;
         this.label.wordWrap = true;
         this.label.x = this.textBg.x + 10;
         this.label.y = this.textBg.y + 10;
         this.label.width = 235;
         this.textBg.width = this.label.width + 20;
         this.textBg.height = 95;
         this.okBtn.y = this.label.height + this.label.y + 88;
         this.noBtn.y = this.okBtn.y;
         super(266,this.noBtn.y + 40);
         setTitleImageData(AssetManager.getImgData("TitlePrompt"));
         this.okBtn.x = (this.width - this.okBtn.width) / 2 - 53;
         this.noBtn.x = (this.width - this.noBtn.width) / 2 + 53;
         this.addChild(this.textBg);
         this.addChild(this.label);
         this.addChild(this.okBtn);
         this.addChild(this.noBtn);
         this.okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
         this.noBtn.addEventListener(MouseEvent.CLICK,this.doNo);
      }
      
      override public function show(param1:Object) : void
      {
         var _loc2_:XML = XmlManager.strongWorldXml.children()[0];
         var _loc3_:Array = String(_loc2_.@tips).split(",");
         this.label.htmlText = StringUtil.substitute(Globalization.getString("expeditionWorld.36"),_loc3_[param1.level * 2],param1.stars,param1.point,param1.retry);
         this.okFn = param1.okfun;
         this.noFn = param1.noFun;
         this.level = param1.level;
         if(param1.retry > 0)
         {
            this.noBtn.visible = true;
            this.okBtn.x = (this.width - this.okBtn.width) / 2 - 53;
         }
         else
         {
            this.noBtn.visible = false;
            this.okBtn.x = (this.width - this.okBtn.width) / 2;
         }
      }
      
      private function doOk(param1:Event) : void
      {
         this.okFn && this.okFn();
         this.close();
      }
      
      private function doNo(param1:Event) : void
      {
         this.noFn && this.noFn();
         this.close();
      }
   }
}

