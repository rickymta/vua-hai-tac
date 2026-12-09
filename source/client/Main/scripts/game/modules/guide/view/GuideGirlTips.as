package game.modules.guide.view
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.guide.manager.GuideManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class GuideGirlTips extends UISprite
   {
      
      private var tipsTF:Label;
      
      private var mouseKey:int;
      
      private var mouseFrm:int = 6;
      
      public var mouseBmp:Bitmap;
      
      private var mousebmpKey:String = "talkmouse1";
      
      private var goto:int = 0;
      
      private var step:int = 0;
      
      public function GuideGirlTips(param1:int)
      {
         var xml:XML = null;
         var bgSK:UISkin = null;
         var nameSK:UISkin = null;
         var textformat:TextFormat = null;
         var nextBtn:Button = null;
         var girlID:int = param1;
         super();
         xml = XmlManager.guideXMl.girl.(@id == girlID)[0];
         bgSK = UIManager.getUISkin("guide_girl");
         this.addChild(bgSK);
         nameSK = UIManager.getUISkin("guide_girl_name");
         nameSK.x = 30;
         nameSK.y = 77;
         this.addChild(nameSK);
         textformat = TextFormatLib.format_0xffddbc_14;
         textformat.leading = 5;
         textformat.letterSpacing = 2;
         this.tipsTF = new Label("",textformat,[FilterLib.glow_0x272727],false);
         textformat.leading = 0;
         this.tipsTF.wordWrap = true;
         this.tipsTF.width = 260;
         this.tipsTF.height = 50;
         this.tipsTF.x = 50;
         this.tipsTF.y = 120;
         this.tipsTF.wordWrap = true;
         this.addChild(this.tipsTF);
         this.tipsTF.text = xml.@text.toString();
         nextBtn = new Button(Globalization.getString("guide.7"),TextFormatLib.format_0x361514_12,60,UIManager.getMultiUISkin("guide_button"));
         nextBtn.x = 218;
         nextBtn.y = 170;
         nextBtn.textLabel.filters = [];
         nextBtn.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         this.addChild(nextBtn);
         if(int(xml.@type) == 1)
         {
            nextBtn.text = Globalization.getString("Globalization.62");
         }
         else if(int(xml.@type) == 2)
         {
            nextBtn.text = Globalization.getString("guide.7");
         }
         this.goto = int(xml.@next);
         this.step = int(xml.@step);
         this.visible = true;
         this.mouseBmp = new Bitmap();
         addChild(this.mouseBmp);
         this.mouseBmp.x = 285;
         this.mouseBmp.y = 160;
         Core.stg.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         this.runMouse();
         Core.guideView.visible = true;
      }
      
      public function runMouse() : void
      {
         var start:Function = null;
         start = function():void
         {
            mousebmpKey = mousebmpKey == "talkmouse1" ? "talkmouse2" : "talkmouse1";
            mouseBmp.bitmapData = UIManager.getUISkin(mousebmpKey).bitmapData;
         };
         this.stopMouse();
         this.mouseKey = Core.frameAdv.setInterval(this.mouseFrm,start);
      }
      
      private function stopMouse() : void
      {
         Core.frameAdv.clearForId(this.mouseKey);
         this.mouseKey = 0;
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         Core.stg.removeEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         this.stopMouse();
         Core.guideView.visible = false;
         this.dispose();
         if(this.goto != 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_GIRLTIPS,this.goto);
         }
         else if(this.step != 0)
         {
            GuideManager.getInstance().nextStep(this.step);
         }
      }
      
      override public function dispose() : void
      {
         this.stopMouse();
         super.dispose();
      }
   }
}

