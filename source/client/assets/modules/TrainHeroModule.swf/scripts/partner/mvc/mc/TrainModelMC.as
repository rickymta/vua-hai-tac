package partner.mvc.mc
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class TrainModelMC extends Sprite
   {
      
      public var modelList:UIBox;
      
      public var btn_cancel:Button;
      
      public var btn_ok:Button;
      
      public var label_time:Label;
      
      public var label_current:Label;
      
      public var txt_curmodel:Label;
      
      public var txt_curtime:Label;
      
      public var timeList:UIBox;
      
      public var label_notice:Label;
      
      public var label_model:Label;
      
      private var bg_model:UISkin;
      
      private var bg_time:UISkin;
      
      public function TrainModelMC()
      {
         var _loc1_:UISkin = null;
         super();
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(436,32);
         addChild(_loc1_);
         this.label_current = new Label(Globalization.getString("trainHero.38"),TextFormatLib.format_0xFFFFFF_14px,[FilterLib.glow_0x272727]);
         this.label_current.x = 122;
         this.label_current.y = 8;
         addChild(this.label_current);
         this.txt_curtime = new Label("",TextFormatLib.format_0xFF6600_14px,[FilterLib.glow_0x272727]);
         this.txt_curtime.x = 190;
         this.txt_curtime.y = 8;
         addChild(this.txt_curtime);
         this.txt_curmodel = new Label("",TextFormatLib.format_0xFFA800_14px,[FilterLib.glow_0x272727]);
         this.txt_curmodel.x = 250;
         this.txt_curmodel.y = 8;
         addChild(this.txt_curmodel);
         this.bg_model = UIManager.getUISkin("pane_bg");
         this.bg_model.setSize(206,205);
         this.bg_model.x = 9;
         this.bg_model.y = 40;
         addChild(this.bg_model);
         this.modelList = new UIBox();
         this.modelList.x = 20;
         this.modelList.y = 70;
         addChild(this.modelList);
         this.label_model = new Label(Globalization.getString("trainHero.25"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.label_model.x = 88;
         this.label_model.y = 43;
         addChild(this.label_model);
         this.bg_time = UIManager.getUISkin("pane_bg");
         this.bg_time.setSize(206,205);
         this.bg_time.x = 225;
         this.bg_time.y = 40;
         addChild(this.bg_time);
         this.timeList = new UIBox();
         this.timeList.x = 240;
         this.timeList.y = 70;
         addChild(this.timeList);
         this.label_time = new Label(Globalization.getString("trainHero.26"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.label_time.x = 304;
         this.label_time.y = 43;
         addChild(this.label_time);
         this.btn_ok = new Button(Globalization.queding,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_ok.setTextOffset(0,-2);
         this.btn_ok.x = 130;
         this.btn_ok.y = 250;
         addChild(this.btn_ok);
         this.btn_cancel = new Button(Globalization.quxiao,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_cancel.setTextOffset(0,-2);
         this.btn_cancel.x = 249;
         this.btn_cancel.y = 250;
         addChild(this.btn_cancel);
         this.label_notice = new Label(Globalization.getString("trainHero.39"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_notice.x = 100;
         this.label_notice.y = 270;
         addChild(this.label_notice);
      }
      
      public function resize(param1:Number) : Number
      {
         var _loc2_:Number = param1 - this.bg_time.height;
         this.bg_time.height = param1;
         this.bg_model.height = param1;
         this.btn_cancel.y = this.btn_ok.y = this.bg_time.y + param1 + 6;
         this.label_notice.y = this.btn_cancel.y + 20;
         return _loc2_;
      }
   }
}

