package user.view.achievement
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import util.Globalization;
   
   public class CtrlAchievementDetail extends UISprite
   {
      
      public var cIco:CtrlAchievementIco;
      
      public var lblName:Label;
      
      public var lblDes:Label;
      
      public var lblRewardValue:Label;
      
      public var lblScore:Label;
      
      public var id:int;
      
      public var lblTitle:Label;
      
      public var pgsb:ProgressBar;
      
      public var pbg:UISkin;
      
      public var cbShow:CheckBox;
      
      public var cbShowCover:Sprite;
      
      public var rewardContainer:Sprite;
      
      public var unit:Label;
      
      private var wanchengjiangli:Label;
      
      private var achievementScoreBg:UISkin;
      
      private var chenghao:Label;
      
      private var groupSkin:UISkin;
      
      public var titleContainer:Sprite;
      
      public var lblFinishDes:Label;
      
      private var _filters:Array = new Array();
      
      public function CtrlAchievementDetail()
      {
         super();
         this.groupSkin = UIManager.getUISkin("board_bg");
         this.groupSkin.width = 490;
         this.groupSkin.height = 80;
         this.addChild(this.groupSkin);
         this.rewardContainer = new Sprite();
         this.titleContainer = new Sprite();
         addChild(this.rewardContainer);
         addChild(this.titleContainer);
         this.cIco = new CtrlAchievementIco();
         this.cIco.x = 18;
         this.cIco.y = 13;
         addChild(this.cIco);
         this.lblDes = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.lblDes.x = 80;
         this.lblDes.y = 22;
         this.lblDes.height = 20;
         this.lblDes.width = 350;
         this.rewardContainer.x = 90;
         this.rewardContainer.y = 58;
         this.wanchengjiangli = new Label(Globalization.getString("achievement.1"));
         this.wanchengjiangli.setTextFormat(TextFormatLib.format_0xFFB932_12px);
         this.rewardContainer.addChild(this.wanchengjiangli);
         this.unit = new Label();
         this.unit.x = 130;
         this.rewardContainer.addChild(this.unit);
         this.lblRewardValue = new Label();
         addChild(this.lblDes);
         this.lblName = new Label();
         this.lblName.x = 80;
         this.lblName.y = 2;
         addChild(this.lblName);
         this.achievementScoreBg = UIManager.getUISkin("achievementScoreBg");
         this.achievementScoreBg.x = 429;
         addChild(this.achievementScoreBg);
         this.lblScore = new Label("",TextFormatLib.format_0xFFED89_12px_center,[FilterLib.glow_0x272727],false);
         this.lblScore.x = 429;
         this.lblScore.y = 21;
         this.lblScore.width = 61;
         this.lblScore.height = 20;
         addChild(this.lblScore);
         this.lblRewardValue.x = this.wanchengjiangli.width;
         this.rewardContainer.addChild(this.lblRewardValue);
         this.chenghao = new Label(Globalization.getString("achievement.2"));
         this.chenghao.setTextFormat(TextFormatLib.format_0xFFB932_12px);
         this.titleContainer.x = 270;
         this.titleContainer.y = 55;
         this.titleContainer.addChild(this.chenghao);
         this.lblTitle = new Label();
         this.lblTitle.autoSize = "right";
         this.lblTitle.x = 40;
         this.lblTitle.width = 110;
         this.titleContainer.addChild(this.lblTitle);
         this.pbg = UIManager.getUISkin("pro_achieve_bg");
         this.pbg.x = 80;
         this.pbg.y = 39;
         this.pbg.width = 355;
         addChild(this.pbg);
         this.pgsb = new ProgressBar(UIManager.getUISkin("pro_blue2"),null,347);
         this.pgsb.x = 84;
         this.pgsb.y = 42;
         this.addChild(this.pgsb);
         this.lblFinishDes = new Label("",TextFormatLib.white_12px_center,null,false);
         this.lblFinishDes.x = 80;
         this.lblFinishDes.y = 39;
         this.lblFinishDes.height = 20;
         this.lblFinishDes.width = 355;
         addChild(this.lblFinishDes);
         this.cbShow = new CheckBox(Globalization.getString("achievement.3"),TextFormatLib.format_0xffb932_12px);
         this.cbShow.x = 420;
         this.cbShow.y = 58;
         addChild(this.cbShow);
         this.cbShowCover = new Sprite();
         this.cbShowCover.graphics.beginFill(16711680,0);
         this.cbShowCover.graphics.drawRect(this.cbShow.x,this.cbShow.y - 3,this.cbShow.width,this.cbShow.height + 5);
         this.cbShowCover.graphics.endFill();
         this.cbShowCover.buttonMode = true;
         this.cbShowCover.useHandCursor = true;
         addChild(this.cbShowCover);
         this._filters.push(FilterLib.enbaleFilter);
      }
      
      public function set achievementName(param1:String) : void
      {
         this.lblName.text = param1;
         this.lblName.setTextFormat(TextFormatLib.format_0x00FF00_14px);
      }
      
      public function get achievementName() : String
      {
         return this.lblName.text;
      }
      
      public function set description(param1:String) : void
      {
         this.lblDes.text = param1;
      }
      
      public function get description() : String
      {
         return this.lblDes.text;
      }
      
      public function set score(param1:String) : void
      {
         this.lblScore.text = param1;
      }
      
      public function get score() : String
      {
         return this.lblScore.text;
      }
      
      public function set rewardValue(param1:int) : void
      {
         this.lblRewardValue.text = param1.toString();
         this.lblRewardValue.width = 70;
         this.lblRewardValue.autoSize = TextFieldAutoSize.NONE;
         this.lblRewardValue.setTextFormat(TextFormatLib.format_0xFFFFFF_12px_center);
      }
      
      public function get rewardValue() : int
      {
         return int(this.lblRewardValue.text);
      }
      
      public function set title(param1:String) : void
      {
         this.lblTitle.text = param1;
         this.chenghao.x = 106 - this.lblTitle.textWidth;
         this.lblTitle.setTextFormat(TextFormatLib.format_0xFFED89_12px);
      }
      
      public function get title() : String
      {
         return this.lblTitle.text;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         if(param1)
         {
            this.groupSkin.filters = this._filters;
            this.rewardContainer.filters = this._filters;
            this.titleContainer.filters = this._filters;
            this.cIco.filters = this._filters;
            this.lblDes.filters = this._filters;
            this.lblName.filters = this._filters;
            this.achievementScoreBg.filters = this._filters;
            this.lblScore.filters = this._filters;
         }
         else
         {
            this.groupSkin.filters = [];
            this.rewardContainer.filters = [];
            this.titleContainer.filters = [];
            this.cIco.filters = [];
            this.lblDes.filters = [];
            this.lblName.filters = [];
            this.achievementScoreBg.filters = [];
            this.lblScore.filters = [FilterLib.glow_0x272727];
         }
      }
   }
}

