package mvc.view
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mvc.mediators.HolidayMediator;
   import mvc.view.mc.ActivityIcon;
   import mx.resources.ResourceManager;
   
   public class HolidayActivityWindow extends PopUpWindow
   {
      
      public var activityImg:ActivityIcon;
      
      public var countdownTxt:Label;
      
      public var descriptionTxt1:Label;
      
      public var descriptionTxt2:Label;
      
      private var currentScoreTxt:Label;
      
      private var turningCountTxt:Label;
      
      public var receiveBtn:Button;
      
      public var btn_drop:ImgButton;
      
      public var timeInfoTxt:Label;
      
      private var txtBg1:UISkin;
      
      private var txtBg2:UISkin;
      
      private var currentScore:Label;
      
      private var turningCount:Label;
      
      private var tipsTxt:Label;
      
      private var splitSK3:UISkin;
      
      public var timeTxt:Label;
      
      private var _scrollPaneLeft:ScrollPane;
      
      private var _scrollPaneRight:ScrollPane;
      
      public var count:int;
      
      public function HolidayActivityWindow()
      {
         super(535,508);
         this.isLive = true;
         this.allowDrag = true;
         this.setTitleImageData(UIManager.getUISkin("title_holidayActivity").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.width = 515;
         _loc1_.height = 453;
         _loc1_.x = 5;
         pane.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("icon_bg");
         _loc2_.width = 489;
         _loc2_.height = 256;
         _loc2_.x = 17;
         _loc2_.y = 5;
         pane.addChild(_loc2_);
         this.activityImg = new ActivityIcon();
         this.activityImg.setSize(485,252);
         this.activityImg.x = 19;
         this.activityImg.y = 7;
         pane.addChild(this.activityImg);
         var _loc3_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc3_.width = 250;
         _loc3_.height = 180;
         _loc3_.x = 15;
         _loc3_.y = 270;
         pane.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc4_.width = 244;
         _loc4_.height = 180;
         _loc4_.x = 265;
         _loc4_.y = 270;
         pane.addChild(_loc4_);
         this.timeTxt = new Label(ResourceManager.getInstance().getString("Globalization","Holiday.14"),TextFormatLib.format_0xFF6D00_12px,[FilterLib.glow_0x272727]);
         this.timeTxt.x = 35;
         this.timeTxt.y = 225;
         pane.addChild(this.timeTxt);
         this.timeInfoTxt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],false);
         this.timeInfoTxt.x = 62;
         this.timeInfoTxt.y = 243;
         this.timeInfoTxt.width = 420;
         this.timeInfoTxt.height = 50;
         pane.addChild(this.timeInfoTxt);
         var _loc5_:Label = new Label(ResourceManager.getInstance().getString("Globalization","Holiday.15"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 112;
         _loc5_.y = 278;
         pane.addChild(_loc5_);
         var _loc6_:Label = new Label(ResourceManager.getInstance().getString("Globalization","Holiday.16"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 300;
         _loc6_.y = 278;
         pane.addChild(_loc6_);
         this.countdownTxt = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.countdownTxt.x = 400;
         this.countdownTxt.y = 278;
         pane.addChild(this.countdownTxt);
         var _loc7_:UISkin = UIManager.getUISkin("line2");
         _loc7_.x = 18;
         _loc7_.y = 298;
         _loc7_.width = 235;
         pane.addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("line2");
         _loc8_.x = 272;
         _loc8_.y = 298;
         _loc8_.width = 233;
         pane.addChild(_loc8_);
         var _loc9_:TextFormat = TextFormatLib.format_0xFFED89_12px;
         _loc9_.leading = 4;
         this.descriptionTxt1 = new Label("",_loc9_,[FilterLib.glow_0x272727]);
         this.descriptionTxt1.width = 224;
         this.descriptionTxt1.mouseWheelEnabled = false;
         this.descriptionTxt1.wordWrap = true;
         this._scrollPaneLeft = new ScrollPane(230,75);
         this._scrollPaneLeft.x = 26;
         this._scrollPaneLeft.y = 305;
         pane.addChild(this._scrollPaneLeft);
         this._scrollPaneLeft.addToPane(this.descriptionTxt1);
         _loc9_.leading = 5;
         this._scrollPaneRight = new ScrollPane(224,95);
         this._scrollPaneRight.x = 276;
         this._scrollPaneRight.y = 305;
         pane.addChild(this._scrollPaneRight);
         this.descriptionTxt2 = new Label("",_loc9_,[FilterLib.glow_0x272727]);
         this.descriptionTxt2.width = 214;
         this.descriptionTxt2.mouseWheelEnabled = false;
         this.descriptionTxt2.wordWrap = true;
         this._scrollPaneRight.addToPane(this.descriptionTxt2);
         _loc9_.leading = 0;
         this.splitSK3 = UIManager.getUISkin("line2");
         this.splitSK3.x = 272;
         this.splitSK3.y = 410;
         this.splitSK3.width = 233;
         pane.addChild(this.splitSK3);
         this.tipsTxt = new Label(ResourceManager.getInstance().getString("Globalization","Holiday.17"),TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.tipsTxt.x = 295;
         this.tipsTxt.y = 420;
         pane.addChild(this.tipsTxt);
         this.txtBg1 = UIManager.getUISkin("level_bg");
         this.txtBg1.x = 35;
         this.txtBg1.y = 393;
         this.txtBg1.width = 123;
         pane.addChild(this.txtBg1);
         this.currentScore = new Label(ResourceManager.getInstance().getString("Globalization","Holiday.18"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.currentScore.x = 37;
         this.currentScore.y = 393;
         pane.addChild(this.currentScore);
         this.currentScoreTxt = new Label("",TextFormatLib.format_0xfff5ce_12px_center,[FilterLib.glow_0x272727],false);
         this.currentScoreTxt.x = 95;
         this.currentScoreTxt.y = 393;
         this.currentScoreTxt.width = 65;
         this.currentScoreTxt.height = 20;
         pane.addChild(this.currentScoreTxt);
         this.txtBg2 = UIManager.getUISkin("level_bg");
         this.txtBg2.x = 35;
         this.txtBg2.y = 418;
         this.txtBg2.width = 123;
         pane.addChild(this.txtBg2);
         this.turningCount = new Label(ResourceManager.getInstance().getString("Globalization","Holiday.19"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.turningCount.x = 37;
         this.turningCount.y = 418;
         pane.addChild(this.turningCount);
         this.turningCountTxt = new Label("",TextFormatLib.format_0xfff5ce_12px_center,[FilterLib.glow_0x272727],false);
         this.turningCountTxt.x = 95;
         this.turningCountTxt.y = 418;
         this.turningCountTxt.width = 65;
         this.turningCountTxt.height = 20;
         pane.addChild(this.turningCountTxt);
         this.receiveBtn = new Button(ResourceManager.getInstance().getString("Globalization","Holiday.20"),null,85);
         this.receiveBtn.x = 165;
         this.receiveBtn.y = 403;
         pane.addChild(this.receiveBtn);
         this.btn_drop = new ImgButton(UIManager.getMultiUISkin("holiday_dropBtn"));
         this.btn_drop.x = 428;
         this.btn_drop.y = 12;
         pane.addChild(this.btn_drop);
         AppFacade.instance.registerMediator(new HolidayMediator(this));
      }
      
      public function setInfo(param1:Object) : void
      {
         this.currentScoreTxt.text = "" + param1.point;
         this.turningCountTxt.text = "" + param1.times;
         this.count = int(param1.times);
      }
      
      public function set isOpen(param1:Boolean) : void
      {
         if(param1)
         {
            this.txtBg2.visible = true;
            this.txtBg1.visible = true;
            this.currentScoreTxt.visible = true;
            this.turningCountTxt.visible = true;
            this.receiveBtn.visible = true;
            this.currentScore.visible = true;
            this.turningCount.visible = true;
            this.tipsTxt.visible = true;
            this.splitSK3.visible = true;
            this._scrollPaneLeft.updateMaxHeight(75);
            this._scrollPaneRight.updateMaxHeight(95);
         }
         else
         {
            this.txtBg2.visible = false;
            this.txtBg1.visible = false;
            this.currentScoreTxt.visible = false;
            this.turningCountTxt.visible = false;
            this.receiveBtn.visible = false;
            this.currentScore.visible = false;
            this.turningCount.visible = false;
            this.tipsTxt.visible = false;
            this.splitSK3.visible = false;
            this._scrollPaneLeft.updateMaxHeight(132);
            this._scrollPaneRight.updateMaxHeight(132);
         }
      }
      
      public function set drop(param1:Boolean) : void
      {
         this.btn_drop.visible = param1;
      }
      
      override public function get posHeight() : Number
      {
         return 508;
      }
   }
}

