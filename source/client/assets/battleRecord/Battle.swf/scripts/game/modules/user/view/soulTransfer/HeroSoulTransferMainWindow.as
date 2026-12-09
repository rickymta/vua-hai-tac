package game.modules.user.view.soulTransfer
{
   import game.manager.UIManager;
   import game.modules.user.HeroSoulTansferStringConst;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   
   public final class HeroSoulTransferMainWindow extends PopUpWindow
   {
      
      public static const NAME:String = "HeroSoulTransferMainWindow";
      
      public var tabBar:TabPane;
      
      private var tabBG:UISkin;
      
      public var linerTransfer:PageOfLinerTransfer;
      
      public var freeTransfer:PageOfFreeTransfer;
      
      public var freeTransfreOfTwo:PageOfFreeTransfer;
      
      public function HeroSoulTransferMainWindow()
      {
         super(721,470);
         this.tabBG = UIManager.getUISkin("tab_bg");
         this.tabBG.x = 0;
         this.tabBG.width = 100;
         this.pane.addChild(this.tabBG);
         this.setTitleImageData(UIManager.getUISkin("title_hero_soul_transfer").bitmapData);
         this.tabBar = new TabPane([HeroSoulTansferStringConst.soulTransfer_1,HeroSoulTansferStringConst.soulTransfer_2,HeroSoulTansferStringConst.soulTransfer_54],0,66);
         this.tabBar.x = 8;
         this.tabBar.y = 17;
         this.pane.addChild(this.tabBar);
         this.linerTransfer = new PageOfLinerTransfer();
         this.linerTransfer.x = -11;
         this.linerTransfer.y = -65;
         this.freeTransfer = new PageOfFreeTransfer();
         this.freeTransfer.x = -11;
         this.freeTransfer.y = -65;
         this.freeTransfreOfTwo = new PageOfFreeTransfer();
         this.freeTransfreOfTwo.x = -11;
         this.freeTransfreOfTwo.y = -65;
         this.tabBar.addToTab(this.linerTransfer,0);
         this.tabBar.addToTab(this.freeTransfer,1);
         this.tabBar.addToTab(this.freeTransfreOfTwo,2);
         this.isLive = false;
      }
      
      override public function dispose() : void
      {
         CustomToolTipManager.instance.removeTip();
         super.dispose();
      }
   }
}

