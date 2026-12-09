package peakedness.mvc.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mx.utils.StringUtil;
   import peakedness.mvc.mediator.PeakednessBattleMeaiator;
   import peakedness.mvc.view.win.FormationBattleComp;
   import util.Globalization;
   
   public class PeakednessBattleWindow extends UISprite
   {
      
      public var formationComp:FormationBattleComp;
      
      public var myFormationComp:FormationBattleComp;
      
      public var tabBar:TabPane;
      
      public var btn_startBattle:ImgButton;
      
      public var level:int;
      
      public var getAwardList:Array;
      
      private var _boxReward:Object;
      
      public var selectedIndex:int;
      
      private var arenaSelect:UISkin;
      
      public var tf_condition:Label;
      
      public var tf_difficulty:Label;
      
      private var tf_dis:Label;
      
      public function PeakednessBattleWindow()
      {
         super();
         this.initUI();
         this.initEvent();
      }
      
      private function initEvent() : void
      {
         var _loc1_:UISprite = null;
         for each(_loc1_ in this.getAwardList)
         {
            _loc1_.addEventListener(MouseEvent.CLICK,this.onBoxClickHandler);
         }
      }
      
      protected function onBoxClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:UISprite = param1.currentTarget as UISprite;
         var _loc3_:int = int(_loc2_.name.replace("getAward_",""));
         this.arenaSelect.x = _loc2_.x - 5;
         this.arenaSelect.y = _loc2_.y - 5;
         this.setText(_loc3_);
      }
      
      private function setText(param1:int) : void
      {
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         this.selectedIndex = param1;
         var _loc2_:Array = [Globalization.getString("peakedness.23"),Globalization.getString("peakedness.24"),Globalization.getString("peakedness.25"),Globalization.getString("peakedness.26")];
         var _loc3_:Array = ["#ffff00","#ff0000","#ff00ff","#E15E07"];
         var _loc4_:XMLList = XmlManager.mountain_challengeXml.mountain_challenge;
         var _loc5_:Array = String(_loc4_[0].@rewardReview).split(",");
         var _loc6_:Array = _loc5_[this.level].split("|");
         var _loc7_:Array = _loc6_[param1 - 1].split("&");
         var _loc8_:String = "";
         this.tf_difficulty.htmlText = StringUtil.substitute(Globalization.getString("peakedness.27"),"<font color=\'" + _loc3_[param1 - 1] + "\'>" + _loc2_[param1 - 1] + "</font>");
         this.tf_dis.width = 280;
         this.tf_dis.wordWrap = true;
         this.tf_dis.multiline = true;
         var _loc9_:int = 0;
         while(_loc9_ < _loc7_.length)
         {
            _loc10_ = int(_loc7_[_loc9_].split("#")[0]);
            _loc11_ = int(_loc7_[_loc9_].split("#")[1]);
            _loc8_ += MessageReceive.getItemColorName(_loc10_) + "*" + _loc11_ + "，";
            if(_loc9_ == _loc7_.length - 1)
            {
               _loc8_ = _loc8_.slice(0,_loc8_.length - 1);
            }
            if(_loc9_ % 2 == 1)
            {
               _loc8_ += "\n";
            }
            _loc9_++;
         }
         this.tf_dis.htmlText = _loc8_;
      }
      
      private function initUI() : void
      {
         this.selectedIndex = 4;
         var _loc1_:UISkin = addChild(UIManager.getUISkin("group_bg")) as UISkin;
         _loc1_.setSize(645,195);
         this.addChild(_loc1_);
         _loc1_.x = 7;
         _loc1_.y = 4;
         this.formationComp = new FormationBattleComp(true);
         this.addChild(this.formationComp);
         this.formationComp.x = 467;
         this.formationComp.y = 18;
         this.myFormationComp = new FormationBattleComp();
         this.addChild(this.myFormationComp);
         this.myFormationComp.x = 25;
         this.myFormationComp.y = 18;
         var _loc2_:UISkin = UIManager.getUISkin("enemy");
         this.addChild(_loc2_);
         _loc2_.x = 608;
         _loc2_.y = 10;
         _loc2_ = UIManager.getUISkin("my");
         this.addChild(_loc2_);
         _loc2_.x = 12;
         _loc2_.y = 10;
         _loc2_ = UIManager.getUISkin("vs");
         this.addChild(_loc2_);
         _loc2_.x = (this.width - _loc2_.width) / 2;
         _loc2_.y = 63 - 17;
         var _loc3_:UISprite = new UISprite();
         this.addChild(_loc3_);
         _loc3_.x = 19;
         _loc3_.y = 223 - 17;
         _loc1_ = addChild(UIManager.getUISkin("text_bg")) as UISkin;
         _loc1_.setSize(660,145);
         _loc3_.addChild(_loc1_);
         _loc1_.x = -20;
         _loc1_.y = -2;
         var _loc4_:UISprite = this.getBoxUI();
         _loc4_.x = 76;
         _loc4_.y = 21;
         _loc3_.addChild(_loc4_);
         this.tf_condition = new Label(Globalization.getString("peakedness.29"),TextFormatLib.format_0x00FF00_12px_center_verdana);
         _loc3_.addChild(this.tf_condition);
         this.tf_condition.x = 15;
         this.tf_condition.y = 5;
         this.tf_difficulty = new Label("当前难度：地狱",TextFormatLib.format_0xFFFF00_12px_s);
         _loc3_.addChild(this.tf_difficulty);
         this.tf_difficulty.x = 15;
         this.tf_difficulty.y = 30;
         var _loc5_:Label = new Label(Globalization.getString("peakedness.66"),TextFormatLib.format_0xFFFFFF_12px);
         _loc3_.addChild(_loc5_);
         _loc5_.x = 15;
         _loc5_.y = 110;
         _loc5_ = new Label(Globalization.getString("peakedness.64"),TextFormatLib.format_0xFFB932_12px);
         _loc5_.x = 15;
         _loc5_.y = 55;
         _loc3_.addChild(_loc5_);
         this.tf_dis = new Label(Globalization.getString("peakedness.64"),TextFormatLib.format_0xFFB932_12px);
         this.tf_dis.x = _loc5_.x + _loc5_.textWidth;
         this.tf_dis.y = _loc5_.y;
         _loc3_.addChild(this.tf_dis);
         this.setText(4);
         this.btn_startBattle = new ImgButton(UIManager.getMultiUISkin("btn_play"));
         this.addChild(this.btn_startBattle);
         this.btn_startBattle.setTextOffset(0,-3);
         this.btn_startBattle.x = (this.width - this.btn_startBattle.width) / 2;
         this.btn_startBattle.y = 350;
      }
      
      private function getBoxUI() : UISprite
      {
         var _loc3_:UISkin = null;
         this.getAwardList = [];
         var _loc1_:UISprite = new UISprite();
         this.arenaSelect = UIManager.getUISkin("selected_general");
         this.arenaSelect.smoothing = true;
         _loc1_.addChild(this.arenaSelect);
         this.arenaSelect.setSize(150,50);
         var _loc2_:UISprite = new UISprite();
         var _loc4_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc4_.smoothing = true;
         _loc4_.setSize(140,40);
         _loc2_.addChild(_loc4_);
         _loc4_ = UIManager.getUISkin("icon_star");
         _loc4_.smoothing = true;
         _loc2_.addChild(_loc4_);
         _loc4_.x = 44;
         _loc4_.y = 9;
         _loc4_ = UIManager.getUISkin("icon_star");
         _loc4_.smoothing = true;
         _loc2_.addChild(_loc4_);
         _loc4_.x = 66;
         _loc4_.y = 9;
         _loc4_ = UIManager.getUISkin("icon_star");
         _loc4_.smoothing = true;
         _loc2_.addChild(_loc4_);
         _loc4_.x = 88;
         _loc4_.y = 9;
         _loc4_ = UIManager.getUISkin("icon_star");
         _loc4_.smoothing = true;
         _loc2_.addChild(_loc4_);
         _loc4_.x = 110;
         _loc4_.y = 9;
         _loc3_ = UIManager.getUISkin("icon_item");
         _loc3_.smoothing = true;
         _loc2_.addChild(_loc3_);
         _loc3_.x = 1;
         _loc3_.y = -1;
         _loc2_.name = "getAward_4";
         _loc2_.buttonMode = true;
         this.getAwardList.push(_loc2_);
         _loc1_.addChild(_loc2_);
         _loc2_.x = 275;
         _loc2_.y = 4;
         this.arenaSelect.x = _loc2_.x - 5;
         this.arenaSelect.y = _loc2_.y - 5;
         _loc2_ = new UISprite();
         _loc4_ = UIManager.getUISkin("text_bg_11");
         _loc4_.setSize(140,40);
         _loc4_.smoothing = true;
         _loc2_.addChild(_loc4_);
         _loc4_ = UIManager.getUISkin("icon_star");
         _loc4_.smoothing = true;
         _loc2_.addChild(_loc4_);
         _loc4_.x = 44;
         _loc4_.y = 9;
         _loc4_ = UIManager.getUISkin("icon_star");
         _loc4_.smoothing = true;
         _loc2_.addChild(_loc4_);
         _loc4_.x = 66;
         _loc4_.y = 9;
         _loc4_ = UIManager.getUISkin("icon_star");
         _loc4_.smoothing = true;
         _loc2_.addChild(_loc4_);
         _loc4_.x = 88;
         _loc4_.y = 9;
         _loc3_ = UIManager.getUISkin("icon_item");
         _loc3_.smoothing = true;
         _loc2_.addChild(_loc3_);
         _loc3_.x = 1;
         _loc3_.y = -1;
         _loc2_.name = "getAward_3";
         this.getAwardList.push(_loc2_);
         _loc2_.buttonMode = true;
         _loc1_.addChild(_loc2_);
         _loc2_.x = 418;
         _loc2_.y = 5;
         _loc2_ = new UISprite();
         _loc4_ = UIManager.getUISkin("text_bg_11");
         _loc4_.setSize(140,40);
         _loc4_.smoothing = true;
         _loc2_.addChild(_loc4_);
         _loc4_ = UIManager.getUISkin("icon_star");
         _loc4_.smoothing = true;
         _loc2_.addChild(_loc4_);
         _loc4_.x = 44;
         _loc4_.y = 9;
         _loc4_ = UIManager.getUISkin("icon_star");
         _loc2_.addChild(_loc4_);
         _loc4_.smoothing = true;
         _loc4_.x = 66;
         _loc4_.y = 9;
         _loc3_ = UIManager.getUISkin("icon_item");
         _loc3_.smoothing = true;
         _loc2_.addChild(_loc3_);
         _loc3_.x = 1;
         _loc3_.y = -1;
         _loc2_.name = "getAward_2";
         this.getAwardList.push(_loc2_);
         _loc2_.buttonMode = true;
         _loc1_.addChild(_loc2_);
         _loc2_.x = 275;
         _loc2_.y = 50;
         _loc2_ = new UISprite();
         _loc4_ = UIManager.getUISkin("text_bg_11");
         _loc4_.setSize(140,40);
         _loc4_.smoothing = true;
         _loc2_.addChild(_loc4_);
         _loc4_ = UIManager.getUISkin("icon_star");
         _loc2_.addChild(_loc4_);
         _loc4_.smoothing = true;
         _loc4_.x = 44;
         _loc4_.y = 9;
         _loc3_ = UIManager.getUISkin("icon_item");
         _loc3_.smoothing = true;
         _loc2_.addChild(_loc3_);
         _loc2_.buttonMode = true;
         _loc3_.x = 1;
         _loc3_.y = -1;
         _loc2_.name = "getAward_1";
         this.getAwardList.push(_loc2_);
         _loc1_.addChild(_loc2_);
         _loc2_.x = 418;
         _loc2_.y = 50;
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(PeakednessBattleMeaiator.NAME);
         super.dispose();
      }
      
      public function setTipData() : void
      {
         var _loc1_:XMLList = XmlManager.mountain_challengeXml.mountain_challenge;
         var _loc2_:Array = String(_loc1_[0].@rewardReview).split(",");
         var _loc3_:Array = _loc2_[this.level].split("|");
         var _loc4_:int = 0;
         while(_loc4_ < 4)
         {
            _loc4_++;
         }
         this.setText(4);
      }
      
      override public function get width() : Number
      {
         return 670;
      }
   }
}

