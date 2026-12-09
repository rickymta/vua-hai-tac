package peakedness.mvc.view
{
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import peakedness.mvc.mediator.PeakednessFormationMeaiator;
   import peakedness.mvc.view.win.FormationComp;
   import peakedness.mvc.view.win.HeroListSprite;
   import peakedness.mvc.view.win.PersonSlot;
   import util.Globalization;
   
   public class PeakednessFormationWindow extends PopUpWindow
   {
      
      public var heroListSprite:HeroListSprite;
      
      public var formationComp:FormationComp;
      
      public var hirePersonSolt:PersonSlot;
      
      public var hireBtn:Button;
      
      public var battleWin:PeakednessBattleWindow;
      
      public var tabBar:TabPane;
      
      public var isSaveFormation:Boolean;
      
      public var skipMovieCB:CheckBox;
      
      public function PeakednessFormationWindow()
      {
         super(670,460);
         this.initUI();
         AppFacade.instance.registerMediator(new PeakednessFormationMeaiator(this));
      }
      
      private function initUI() : void
      {
         setTitleImageData(UIManager.getUISkin("tf_set").bitmapData,-33);
         this.battleWin = new PeakednessBattleWindow();
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         this.addChild(_loc1_);
         _loc1_.setSize(660,18);
         _loc1_.y = 40;
         _loc1_.x = 4;
         this.tabBar = new TabPane([Globalization.getString("peakedness.31"),Globalization.getString("peakedness.32")],0,60);
         this.addChild(this.tabBar);
         this.tabBar.x = 5;
         this.tabBar.y = 55;
         this.tabBar.addToTab(this.battleWin,0);
         var _loc2_:UISprite = new UISprite();
         this.heroListSprite = new HeroListSprite();
         this.heroListSprite.x = 15;
         this.heroListSprite.y = 10;
         _loc2_.addChild(this.heroListSprite);
         var _loc3_:UISkin = _loc2_.addChild(UIManager.getUISkin("pane_bg")) as UISkin;
         _loc3_.setSize(75,90);
         _loc3_.x = 163;
         _loc3_.y = 10;
         var _loc4_:Label = _loc2_.addChild(new Label(Globalization.getString("peakedness.33"),TextFormatLib.format_0xebce82_12px)) as Label;
         _loc4_.x = 174;
         _loc4_.y = 11;
         this.hirePersonSolt = new PersonSlot();
         _loc2_.addChild(this.hirePersonSolt);
         this.hirePersonSolt.x = 176;
         this.hirePersonSolt.y = 39;
         this.hireBtn = new Button(Globalization.getString("peakedness.34"),null,68,UIManager.getMultiUISkin("btn_topMenu"));
         _loc2_.addChild(this.hireBtn);
         this.hireBtn.x = 168;
         this.hireBtn.y = 106;
         this.hireBtn.setTextOffset(0,-3);
         _loc3_ = _loc2_.addChild(UIManager.getUISkin("pane_bg")) as UISkin;
         _loc3_.setSize(397,375);
         _loc3_.x = 217 + 30;
         _loc3_.y = 2 + 8;
         _loc4_ = _loc2_.addChild(new Label(Globalization.getString("peakedness.35"),TextFormatLib.format_0xebce82_12px)) as Label;
         _loc4_.x = _loc3_.x + (_loc3_.width - _loc4_.textWidth) / 2;
         _loc4_.y = 3 + 8;
         this.formationComp = new FormationComp();
         this.formationComp.x = 230 + 30;
         this.formationComp.y = 30 + 8;
         _loc2_.addChild(this.formationComp);
         _loc3_ = _loc2_.addChild(UIManager.getUISkin("formation_bg")) as UISkin;
         _loc3_.setSize(105,245);
         _loc3_.x = 498 + 30;
         _loc3_.y = 30 + 8;
         _loc3_ = UIManager.getUISkin("line2");
         _loc3_.setSize(330,2);
         _loc3_.x = 250 + 30;
         _loc3_.y = 326 + 8;
         var _loc5_:Label = new Label(Globalization.getString("peakedness.37"),TextFormatLib.format_0xFFED89_12px);
         _loc2_.addChild(_loc5_);
         _loc5_.x = 337 + 30;
         _loc5_.y = 317 + 8;
         _loc5_ = new Label("",TextFormatLib.format_0xFFED89_12px);
         _loc5_.autoSize = TextFieldAutoSize.LEFT;
         _loc5_.multiline = true;
         _loc5_.width = 100;
         _loc5_.text = Globalization.getString("peakedness.38");
         _loc5_.x = 500 + 30;
         _loc5_.y = 55 + 8;
         _loc2_.addChild(_loc5_);
         this.tabBar.addToTab(_loc2_,1);
         this.skipMovieCB = new CheckBox(Globalization.getString("copy.skipbattle"),TextFormatLib.format_0xFFED89_12px);
         this.skipMovieCB.x = 565;
         this.skipMovieCB.y = 425;
         this.skipMovieCB.textFilters = [FilterLib.glow_0x272727];
         this.skipMovieCB.isCheck = true;
         addChild(this.skipMovieCB);
         var _loc6_:int = int(XmlManager.mountain_challengeXml.mountain_challenge.@vip_num);
         var _loc7_:int = int(MainData.getInstance().userData.vip);
         this.skipMovieCB.visible = _loc7_ >= _loc6_;
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(PeakednessFormationMeaiator.NAME);
         super.dispose();
      }
   }
}

