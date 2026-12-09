package wanted.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.Environment;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.ModelUtilities;
   import util.TextStyle;
   import util.time.TimeManager;
   import wanted.mediator.WantedActWindowMediator;
   
   public class WantedActWindow extends PopUpWindow
   {
      
      private var comBg:UISkin;
      
      private var myRankLb:Label;
      
      public var myRankValueLb:Label;
      
      private var curRankLv:Label;
      
      public var curRankValue:Label;
      
      public var refreshBtn:Button;
      
      public var timeLb:Label;
      
      public var userReward:RewardIconComp;
      
      public var firstLb:RankLabel;
      
      public var secondLb:RankLabel;
      
      public var thirdLb:RankLabel;
      
      public var exchangeValueLb:Label;
      
      private var ruleLb:Label;
      
      private var explaneLb:Label;
      
      public var explaneBtn:ImgButton;
      
      public var lookRewardBtn:ImgButton;
      
      public var exchangeBtn:Button;
      
      private var rankSk:UISkin;
      
      private var nameSk:UISkin;
      
      private var rankValueSk:UISkin;
      
      private var awardSk:UISkin;
      
      private var expScrPane:ScrollPane;
      
      private var exchangeTipLb:Label;
      
      private var exchangeTipLb2:Label;
      
      private var topTimeLb:Label;
      
      private var sendAwardLb:Label;
      
      public var coolTime:int;
      
      public var exchangeNum:int;
      
      public function WantedActWindow()
      {
         var _loc1_:UISkin = null;
         var _loc7_:RankItem = null;
         super(470,600);
         setTitleImageData(AssetManager.getImgData("wantedModuleTitle"),-15);
         this.topTimeLb = new Label("",TextFormatLib.format_0xFFFFFF_14px);
         this.topTimeLb.x = 15;
         this.topTimeLb.y = 25;
         addChild(this.topTimeLb);
         this.sendAwardLb = new Label(Globalization.getString("wantedModule.8"),TextFormatLib.format_0xFFF600_14px);
         this.sendAwardLb.x = this.topTimeLb.x + 370;
         this.sendAwardLb.y = this.topTimeLb.y;
         addChild(this.sendAwardLb);
         this.comBg = UIManager.getUISkin("wantedModuleBg");
         this.comBg.x = 10;
         this.comBg.y = 50;
         this.comBg.width = 450;
         this.comBg.height = 270;
         addChild(this.comBg);
         this.rankSk = UIManager.getUISkin("wantedRank");
         this.rankSk.x = 25;
         this.rankSk.y = 48;
         addChild(this.rankSk);
         _loc1_ = UIManager.getUISkin("split_vertical");
         _loc1_.height = 20;
         _loc1_.x = this.rankSk.x + 5 + 47;
         _loc1_.y = this.rankSk.y + 8;
         addChild(_loc1_);
         this.nameSk = UIManager.getUISkin("wantedModuleUserName");
         this.nameSk.x = this.rankSk.x + 65;
         this.nameSk.y = this.rankSk.y;
         addChild(this.nameSk);
         _loc1_ = UIManager.getUISkin("split_vertical");
         _loc1_.height = 20;
         _loc1_.x = this.nameSk.x + 15 + 87;
         _loc1_.y = this.rankSk.y + 8;
         addChild(_loc1_);
         this.rankValueSk = UIManager.getUISkin("wantedModuleValue");
         this.rankValueSk.x = this.nameSk.x + 95;
         this.rankValueSk.y = this.rankSk.y;
         addChild(this.rankValueSk);
         _loc1_ = UIManager.getUISkin("split_vertical");
         _loc1_.height = 20;
         _loc1_.x = this.rankValueSk.x + 81;
         _loc1_.y = this.rankSk.y + 8;
         addChild(_loc1_);
         this.awardSk = UIManager.getUISkin("wantedModuleLookAward");
         this.awardSk.x = this.rankValueSk.x + 130;
         this.awardSk.y = this.rankSk.y;
         addChild(this.awardSk);
         this.initComp();
         this.initNameXml();
         this.comBg = UIManager.getUISkin("group_bg");
         this.comBg.x = 10;
         this.comBg.y = 325;
         this.comBg.width = 450;
         this.comBg.height = 255;
         addChild(this.comBg);
         this.firstLb = new RankLabel(new TextFormat("",14,16711680));
         this.firstLb.x = 15;
         this.firstLb.y = 78;
         this.firstLb.rankNameLb.width = 130;
         this.firstLb.rankNameLb.autoSize = "center";
         addChild(this.firstLb);
         this.secondLb = new RankLabel(new TextFormat("",14,61695));
         this.secondLb.x = this.firstLb.x;
         this.secondLb.y = this.firstLb.y + 63;
         this.secondLb.rankNameLb.width = 130;
         this.secondLb.rankNameLb.autoSize = "center";
         addChild(this.secondLb);
         this.thirdLb = new RankLabel(new TextFormat("",14,16762368));
         this.thirdLb.x = this.firstLb.x;
         this.thirdLb.y = this.secondLb.y + 63;
         this.thirdLb.rankNameLb.width = 130;
         this.thirdLb.rankNameLb.autoSize = "center";
         addChild(this.thirdLb);
         this.myRankLb = new Label(Globalization.getString("wantedModule.9"),TextFormatLib.format_0xFFF600_14px);
         this.myRankLb.x = 45;
         this.myRankLb.y = 280;
         addChild(this.myRankLb);
         this.myRankValueLb = new Label("",TextFormatLib.format_0xFFF600_14px);
         this.myRankValueLb.x = this.myRankLb.x + 80;
         this.myRankValueLb.y = 280;
         addChild(this.myRankValueLb);
         this.curRankLv = new Label(Globalization.getString("wantedModule.10"),TextFormatLib.format_0xFFF600_14px);
         this.curRankLv.x = this.myRankValueLb.x + 60;
         this.curRankLv.y = 280;
         addChild(this.curRankLv);
         this.curRankValue = new Label("",TextFormatLib.format_0xFFF600_14px);
         this.curRankValue.x = this.curRankLv.x + 65;
         this.curRankValue.y = 280;
         addChild(this.curRankValue);
         this.refreshBtn = new Button(Globalization.getString("wantedModule.11"),TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("button_big"));
         this.refreshBtn.x = this.curRankValue.x + 55;
         this.refreshBtn.y = 277;
         addChild(this.refreshBtn);
         this.timeLb = new Label(Globalization.getString("wantedModule.12"),TextFormatLib.format_0x00FF00_12px);
         this.timeLb.x = this.refreshBtn.x + 80;
         this.timeLb.y = 280;
         addChild(this.timeLb);
         var _loc2_:int = 0;
         while(_loc2_ < 3)
         {
            _loc7_ = new RankItem(3,160,148,false);
            _loc7_.setPrize(int(_loc2_ + 1));
            _loc7_._prizeTypeLable.visible = false;
            addChild(_loc7_);
            _loc7_.x = 135;
            _loc7_.y = _loc2_ * 60 + 85;
            _loc2_++;
         }
         this.userReward = new RewardIconComp();
         this.userReward.x = 32;
         this.userReward.y = 320;
         addChild(this.userReward);
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_4");
         _loc3_.width = 260;
         _loc3_.height = 235;
         _loc3_.x = 185;
         _loc3_.y = 330;
         addChild(_loc3_);
         var _loc4_:UISprite = new UISprite();
         this.expScrPane = new ScrollPane(240,175);
         this.expScrPane.x = 205;
         this.expScrPane.y = 335;
         this.expScrPane.addToPane(_loc4_);
         addChild(this.expScrPane);
         var _loc5_:TextFormat = new TextFormat("",12,16777215);
         _loc5_.leading = 3;
         this.ruleLb = new Label("",_loc5_);
         this.ruleLb.htmlText = Globalization.getString("wantedModule.1");
         _loc4_.addChild(this.ruleLb);
         this.ruleLb.width = 230;
         this.ruleLb.wordWrap = true;
         this.ruleLb.multiline = true;
         this.ruleLb.visible = false;
         var _loc6_:TextFormat = new TextFormat("",12,65280);
         _loc6_.leading = 3;
         this.explaneLb = new Label("",_loc6_);
         this.explaneLb.htmlText = Globalization.getString("wantedModule.2");
         _loc4_.addChild(this.explaneLb);
         this.explaneLb.width = 230;
         this.explaneLb.wordWrap = true;
         this.explaneLb.multiline = true;
         this.explaneBtn = new ImgButton(UIManager.getMultiUISkin("wantedModuleValueTip"));
         addChild(this.explaneBtn);
         this.explaneBtn.x = 210;
         this.explaneBtn.y = 500;
         this.lookRewardBtn = new ImgButton(UIManager.getMultiUISkin("wantedLookAwardBtn"));
         addChild(this.lookRewardBtn);
         this.lookRewardBtn.x = this.explaneBtn.x + 85;
         this.lookRewardBtn.y = this.explaneBtn.y;
         this.lookRewardBtn.addEventListener(MouseEvent.CLICK,this.rewardWinHandler);
         this.exchangeTipLb = new Label(Globalization.getString("wantedModule.7"),TextFormatLib.format_0xffc600_12px);
         this.exchangeTipLb.x = 15;
         this.exchangeTipLb.y = 500;
         addChild(this.exchangeTipLb);
         this.exchangeTipLb2 = new Label("",TextFormatLib.format_0xffc600_12px);
         this.exchangeTipLb2.x = this.exchangeTipLb.x + 15;
         this.exchangeTipLb2.y = this.exchangeTipLb.y + 20;
         addChild(this.exchangeTipLb2);
         this.exchangeValueLb = new Label("1111",TextFormatLib.format_0x00FF00_12px_center);
         this.exchangeValueLb.x = this.exchangeTipLb.x + 117;
         this.exchangeValueLb.y = 500;
         addChild(this.exchangeValueLb);
         this.exchangeBtn = new Button(Globalization.getString("wantedModule.6"),TextFormatLib.format_0xffb932_12px,75,UIManager.getMultiUISkin("button_big"));
         addChild(this.exchangeBtn);
         this.exchangeBtn.x = 60;
         this.exchangeBtn.y = 540;
         AppFacade.instance.registerMediator(new WantedActWindowMediator(this));
         this.initXml();
      }
      
      private function initXml() : void
      {
         var _loc1_:int = this.getAciTimeId(XmlManager.wantedActXml);
         var _loc2_:XML = XmlManager.wantedActXml.bounty[_loc1_];
         this.exchangeNum = int(_loc2_.@ExchangeCostPoint);
         this.coolTime = int(_loc2_.@cooltime);
         var _loc3_:String = String(_loc2_.@timeinfo);
         this.topTimeLb.htmlText = Globalization.getString("wantedModule.5") + _loc3_;
         this.exchangeTipLb2.htmlText = StringUtil.substitute(Globalization.getString("wantedModule.4"),this.exchangeNum);
         if(this.sendAwardLbVisible())
         {
            this.sendAwardLb.visible = true;
         }
         else
         {
            this.sendAwardLb.visible = false;
         }
      }
      
      private function sendAwardLbVisible() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc2_:int = this.getAciTimeId(XmlManager.wantedActXml);
         var _loc3_:XML = XmlManager.wantedActXml.bounty[_loc2_];
         var _loc5_:Number = Number(ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN)));
         var _loc6_:Number = Number(ModelUtilities.timeStringToNumber(String(_loc3_.@showtime)));
         if(_loc5_ <= _loc6_)
         {
            _loc4_ = true;
         }
         if(_loc4_)
         {
            _loc7_ = Number(ModelUtilities.timeStringToNumber(String(_loc3_.@opentime)));
            _loc8_ = Number(ModelUtilities.timeStringToNumber(String(_loc3_.@endtime)));
            _loc9_ = _loc8_ + Number(_loc3_.@displaytime) * 1000;
            _loc10_ = Number(TimeManager.getInstance().getTime());
            if(_loc10_ > _loc7_ && _loc10_ > _loc8_ && _loc10_ < _loc9_)
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      public function getAciTimeId(param1:XML) : int
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc2_:int = param1.children().length();
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = Number(ModelUtilities.timeStringToNumber(String(param1.children()[_loc4_].@opentime)));
            _loc6_ = Number(ModelUtilities.timeStringToNumber(String(param1.children()[_loc4_].@endtime)));
            _loc7_ = Number(TimeManager.getInstance().getTime());
            if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
            {
               _loc3_ = _loc4_;
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function rewardWinHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(WantedRewardWin.NAME))
         {
            PopUpCenter.removePopUp(WantedRewardWin.NAME);
         }
         var _loc2_:WantedRewardWin = new WantedRewardWin();
         PopUpCenter.addPopUp(WantedRewardWin.NAME,_loc2_,true,true);
      }
      
      private function initComp() : void
      {
      }
      
      private function initNameXml() : void
      {
         var _loc1_:String = XmlManager.worldBoatWar.children().attribute("boatView");
         var _loc2_:Array = _loc1_.split(",");
         var _loc3_:String = _loc2_[0];
         var _loc4_:String = _loc2_[1];
      }
      
      override public function close() : void
      {
         this.lookRewardBtn.removeEventListener(MouseEvent.CLICK,this.rewardWinHandler);
         if(PopUpCenter.containsWin(WantedRewardWin.NAME))
         {
            PopUpCenter.removePopUp(WantedRewardWin.NAME);
         }
         super.close();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(WantedActWindowMediator.NAME);
         super.dispose();
      }
   }
}

