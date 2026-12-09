package partner.mvc.mc
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import util.Globalization;
   
   public class HeroTrainingPositionMC extends Sprite
   {
      
      public var label_trainNotice:Label;
      
      public var btn_openPos:Button;
      
      public var openMC:Sprite;
      
      public var btn_change:Button;
      
      public var btn_cancel:Button;
      
      public var btn_train:Button;
      
      public var label_getExp:Label;
      
      public var label_trainTime:Label;
      
      public var txt_lv:Label;
      
      public var txt_notice:Label;
      
      public var txt_leftTime:Label;
      
      public var head:Icon;
      
      public var label_trainModel:Label;
      
      public var txt_name:Label;
      
      public var txt_trainModel:Label;
      
      public var txt_exp:Label;
      
      public var bar:ProgressBar;
      
      public var label_leftTime:Label;
      
      public var txt_getExp:Label;
      
      public var txt_trainTime:Label;
      
      public var pos_bg:UISkin;
      
      public var overbg:UISkin;
      
      private var selectbg:UISkin;
      
      public function HeroTrainingPositionMC()
      {
         var _loc1_:UISkin = null;
         super();
         this.pos_bg = UIManager.getUISkin("train_bg");
         this.pos_bg.setSize(315,82);
         addChild(this.pos_bg);
         this.overbg = UIManager.getUISkin("focus_general");
         this.overbg.setSize(315,82);
         this.overbg.visible = false;
         addChild(this.overbg);
         this.selectbg = UIManager.getUISkin("selected_general");
         this.selectbg.setSize(323,90);
         this.selectbg.x = -4;
         this.selectbg.y = -4;
         this.btn_openPos = new Button(Globalization.getString("pet.2"),TextFormatLib.format_0xFFB932_12px,94);
         this.btn_openPos.x = 132;
         this.btn_openPos.y = 25;
         addChild(this.btn_openPos);
         this.label_trainNotice = new Label(Globalization.getString("trainHero.24"),TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.label_trainNotice.x = 74;
         this.label_trainNotice.y = 22;
         addChild(this.label_trainNotice);
         _loc1_ = UIManager.getUISkin("formation_bg");
         _loc1_.x = 5;
         _loc1_.y = 7;
         addChild(_loc1_);
         this.openMC = new Sprite();
         addChild(this.openMC);
         this.head = new Icon();
         this.head.x = 5;
         this.head.y = 7;
         this.openMC.addChild(this.head);
         this.txt_lv = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_lv.x = 58;
         this.txt_lv.y = 4;
         this.openMC.addChild(this.txt_lv);
         this.txt_name = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_name.x = 103;
         this.txt_name.y = 4;
         this.openMC.addChild(this.txt_name);
         this.txt_notice = new Label(Globalization.getString("trainHero.71"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.txt_notice.x = 120;
         this.txt_notice.y = 4;
         this.openMC.addChild(this.txt_notice);
         this.label_trainModel = new Label(Globalization.getString("trainHero.25"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_trainModel.x = 58;
         this.label_trainModel.y = 21;
         this.openMC.addChild(this.label_trainModel);
         this.label_trainTime = new Label(Globalization.getString("trainHero.26"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_trainTime.x = 58;
         this.label_trainTime.y = 41;
         this.openMC.addChild(this.label_trainTime);
         this.txt_trainModel = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.txt_trainModel.x = 112;
         this.txt_trainModel.y = 21;
         this.openMC.addChild(this.txt_trainModel);
         this.txt_trainTime = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.txt_trainTime.x = 112;
         this.txt_trainTime.y = 41;
         this.openMC.addChild(this.txt_trainTime);
         this.label_getExp = new Label(Globalization.getString("trainHero.27"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_getExp.x = 188;
         this.label_getExp.y = 21;
         this.openMC.addChild(this.label_getExp);
         this.txt_getExp = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.txt_getExp.x = 242;
         this.txt_getExp.y = 21;
         this.openMC.addChild(this.txt_getExp);
         this.btn_change = new Button(Globalization.getString("trainHero.28"),TextFormatLib.format_0xFFB932_12px,48,UIManager.getMultiUISkin("button_big"));
         this.btn_change.x = 196;
         this.btn_change.y = 50;
         this.openMC.addChild(this.btn_change);
         this.btn_train = new Button(Globalization.getString("trainHero.23"),TextFormatLib.format_0xFFB932_12px,48,UIManager.getMultiUISkin("button_big"));
         this.btn_train.x = 196;
         this.btn_train.y = 50;
         this.openMC.addChild(this.btn_train);
         this.btn_cancel = new Button(Globalization.getString("trainHero.29"),TextFormatLib.format_0xFFB932_12px,48,UIManager.getMultiUISkin("button_big"));
         this.btn_cancel.x = 256;
         this.btn_cancel.y = 50;
         this.openMC.addChild(this.btn_cancel);
         this.label_leftTime = new Label(Globalization.getString("trainHero.30"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_leftTime.x = 188;
         this.label_leftTime.y = 21;
         this.openMC.addChild(this.label_leftTime);
         this.txt_leftTime = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.txt_leftTime.x = 242;
         this.txt_leftTime.y = 21;
         this.openMC.addChild(this.txt_leftTime);
         this.bar = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"),132);
         this.bar.x = 14;
         this.bar.y = 68;
         this.openMC.addChild(this.bar);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 136;
         _loc1_.x = 12;
         _loc1_.y = 65;
         this.openMC.addChild(_loc1_);
         this.txt_exp = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727_3px]);
         this.txt_exp.autoSize = "center";
         this.txt_exp.x = 18;
         this.txt_exp.y = 63;
         this.txt_exp.width = 128;
         this.openMC.addChild(this.txt_exp);
      }
      
      override public function set filters(param1:Array) : void
      {
         if(param1.length)
         {
            addChild(this.selectbg);
         }
         else
         {
            this.selectbg.parent && removeChild(this.selectbg);
         }
      }
   }
}

