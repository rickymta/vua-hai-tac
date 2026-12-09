package user.view.achievement
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.xmlParsers.achievement.AchievementManager;
   import game.xmlParsers.achievement.AchievementParentType;
   import game.xmlParsers.achievement.AchievementSubType;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.tree.treeStyle2.Tree2;
   import mmo.ui.control.tree.treeStyle2.TreeGpNode2;
   import mmo.ui.control.tree.treeStyle2.TreeNode2;
   import util.Globalization;
   
   public class AchievementMainUI extends UISprite
   {
      
      public var tree:Tree2;
      
      public var ctrlShowAchieves:Array;
      
      public var ctrlProgresses:Array;
      
      public var ctrlRecentlyAchieves:Array;
      
      public var ctrlSubTypeProcessContainer:Sprite;
      
      public var ctrlAchievementDetailContainer:Sprite;
      
      public var lblTotalScore:Label;
      
      public var main:Sprite;
      
      public var parentDetailContainer:Sprite;
      
      public var subDetailContainer:Sprite;
      
      public var progressParentTotal:ProgressBar;
      
      public var scpSub:ScrollPane;
      
      public var paneParentBg:CtrlPaneBg;
      
      public var paneSubBg:CtrlPaneBg;
      
      public function AchievementMainUI()
      {
         super();
         this.ctrlShowAchieves = new Array();
         this.ctrlProgresses = new Array();
         this.ctrlRecentlyAchieves = new Array();
         this.addPublicUI();
         this.addParentDetailContainer();
         this.addSubDetailContainer();
      }
      
      private function addPublicUI() : void
      {
         var _loc7_:Vector.<AchievementSubType> = null;
         var _loc8_:int = 0;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.width = 135;
         _loc1_.height = 380;
         this.addChild(_loc1_);
         var _loc2_:Vector.<AchievementParentType> = AchievementManager.getAllAchievementParentType();
         this.tree = new Tree2(new ClassFactory(TreeGpNode2),new ClassFactory(TreeNode2));
         this.tree.addGp("all",Globalization.getString("achievement.4"));
         var _loc3_:uint = _loc2_.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            this.tree.addGp(_loc2_[_loc4_].id.toString(),_loc2_[_loc4_].name);
            if(_loc2_[_loc4_].id == 6)
            {
               break;
            }
            if(_loc2_[_loc4_].subIds)
            {
               _loc7_ = AchievementManager.getAchievementSubTypeByIds(_loc2_[_loc4_].subIds);
               _loc8_ = 0;
               while(_loc8_ < _loc7_.length)
               {
                  this.tree.addToGp(_loc2_[_loc4_].id.toString(),_loc7_[_loc8_].id.toString(),_loc7_[_loc8_].name);
                  _loc8_++;
               }
            }
            _loc4_++;
         }
         var _loc5_:ScrollPane = new ScrollPane(115,355);
         addChild(_loc5_);
         _loc5_.addToPane(this.tree);
         _loc5_.y = 10;
         _loc5_.x = 15;
         var _loc6_:Label = new Label(Globalization.getString("achievement.6"),TextFormatLib.format_0x00FF00_12px);
         _loc6_.x = 30;
         _loc6_.y = 385;
         addChild(_loc6_);
         this.addPanel();
      }
      
      private function addParentDetailContainer() : void
      {
         this.parentDetailContainer = new Sprite();
         this.paneParentBg = new CtrlPaneBg(535,380);
         this.parentDetailContainer.addChild(this.paneParentBg);
         this.parentDetailContainer.x = 140;
         addChild(this.parentDetailContainer);
         var _loc1_:ScrollPane = new ScrollPane(510,300);
         this.parentDetailContainer.addChild(_loc1_);
         this.ctrlSubTypeProcessContainer = new Sprite();
         _loc1_.addToPane(this.ctrlSubTypeProcessContainer);
         _loc1_.x = 10;
         _loc1_.y = 70;
         var _loc2_:UISkin = UIManager.getUISkin("pro_achieve_bg2");
         _loc2_.x = 70;
         _loc2_.y = 25;
         _loc2_.width = 410;
         this.parentDetailContainer.addChild(_loc2_);
         this.progressParentTotal = new ProgressBar(UIManager.getUISkin("pro_blue_bold"),null,390);
         this.progressParentTotal.x = 81;
         this.progressParentTotal.y = 36;
         this.parentDetailContainer.addChild(this.progressParentTotal);
         var _loc3_:UISkin = UIManager.getUISkin("parentProgress");
         _loc3_.x = 234;
         _loc3_.y = 35;
         this.parentDetailContainer.addChild(_loc3_);
         this.parentDetailContainer.visible = false;
      }
      
      private function addSubDetailContainer() : void
      {
         this.paneSubBg = new CtrlPaneBg(535,380);
         this.subDetailContainer = new Sprite();
         this.subDetailContainer.x = 140;
         addChild(this.subDetailContainer);
         this.subDetailContainer.addChild(this.paneSubBg);
         this.scpSub = new ScrollPane(510,330);
         this.subDetailContainer.addChild(this.scpSub);
         this.ctrlAchievementDetailContainer = new Sprite();
         this.scpSub.addToPane(this.ctrlAchievementDetailContainer);
         this.scpSub.x = 14;
         this.scpSub.y = 34;
         this.subDetailContainer.visible = false;
      }
      
      private function addPanel() : void
      {
         var _loc5_:CtrlShowAchieve = null;
         var _loc6_:int = 0;
         var _loc7_:uint = 0;
         var _loc8_:CtrlProgress = null;
         var _loc10_:AchievementParentType = null;
         var _loc12_:CtrlRecentlyAchieve = null;
         this.main = new Sprite();
         this.main.x = 140;
         var _loc1_:CtrlPaneBg = new CtrlPaneBg(365,215,Globalization.getString("achievement.7"));
         var _loc2_:CtrlPaneBg = new CtrlPaneBg(365,160,Globalization.getString("achievement.8"));
         _loc2_.y = 220;
         var _loc3_:CtrlPaneBg = new CtrlPaneBg(175,380,Globalization.getString("achievement.9"));
         _loc3_.x = 370;
         this.main.addChild(_loc1_);
         this.main.addChild(_loc2_);
         this.main.addChild(_loc3_);
         var _loc4_:UIBox = new UIBox();
         _loc4_.lineMaxChildrenNumber = 4;
         _loc4_.lineSpace = 10;
         _loc4_.leftSpace = 18;
         _loc4_.rowSpace = 10;
         _loc4_.topSpace = 15;
         _loc6_ = 0;
         while(_loc6_ < 8)
         {
            _loc5_ = new CtrlShowAchieve();
            _loc5_.visible = false;
            _loc4_.addChild(_loc5_);
            this.ctrlShowAchieves.push(_loc5_);
            _loc6_++;
         }
         _loc4_.x = 10;
         _loc4_.y = 5;
         this.main.addChild(_loc4_);
         var _loc9_:Sprite = new Sprite();
         var _loc11_:Vector.<AchievementParentType> = AchievementManager.getAllAchievementParentType();
         _loc7_ = _loc11_.length;
         _loc6_ = 0;
         while(_loc6_ < _loc7_)
         {
            _loc10_ = _loc11_[_loc6_];
            if(_loc6_ == 5)
            {
               _loc8_ = new CtrlProgress(true);
            }
            else
            {
               _loc8_ = new CtrlProgress();
            }
            _loc8_.achievementName = _loc10_.name;
            _loc8_.ico.setData(UrlManager.getAchievementImgUrl(_loc10_.icon));
            _loc8_.id = _loc10_.id;
            _loc8_.x = _loc6_ * (50 + 8);
            _loc9_.addChild(_loc8_);
            this.ctrlProgresses.push(_loc8_);
            _loc6_++;
         }
         _loc9_.x = 12;
         _loc9_.y = 252;
         this.main.addChild(_loc9_);
         var _loc13_:Sprite = new Sprite();
         _loc6_ = 0;
         while(_loc6_ < 6)
         {
            _loc12_ = new CtrlRecentlyAchieve();
            _loc12_.y = _loc6_ * 57;
            _loc13_.addChild(_loc12_);
            this.ctrlRecentlyAchieves.push(_loc12_);
            _loc12_.visible = false;
            _loc6_++;
         }
         _loc13_.x = 377;
         _loc13_.y = 30;
         this.main.addChild(_loc13_);
         this.lblTotalScore = new Label("",TextFormatLib.format_Verdana_0xFFFF99_18px);
         this.lblTotalScore.x = 400;
         this.lblTotalScore.y = 380;
         this.main.addChild(this.lblTotalScore);
         var _loc14_:UISkin = UIManager.getUISkin("achievementScoreArrow");
         _loc14_.x = 380;
         _loc14_.y = 383;
         this.main.addChild(_loc14_);
         addChild(this.main);
      }
      
      public function showMain() : void
      {
         this.main.visible = true;
         this.subDetailContainer.visible = false;
         this.parentDetailContainer.visible = false;
      }
      
      public function showParentDetail() : void
      {
         this.main.visible = false;
         this.subDetailContainer.visible = false;
         this.parentDetailContainer.visible = true;
      }
      
      public function showSubDetail() : void
      {
         this.main.visible = false;
         this.subDetailContainer.visible = true;
         this.parentDetailContainer.visible = false;
      }
   }
}

