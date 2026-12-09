package game.modules.activity.view.win.redPaperOtherInfo
{
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   
   public class RedPaperGrapInfo extends PopUpWindow
   {
      
      public static const NAME:String = "RedPaperGrapInfo";
      
      public var _tabBar:TabPane;
      
      private var curPaperWin:CurPaperComp;
      
      public var selectTabIndex:int;
      
      public function RedPaperGrapInfo()
      {
         super(275,475,UIManager.getUISkin("RedGrapBg"));
         setTitleImageData(UIManager.getUISkin("RedGrapTitle").bitmapData,-10);
         this.closeBtn.alpha = 0;
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(255,420);
         _loc1_.x = 10;
         _loc1_.y = 57 - 30;
         addChild(_loc1_);
         this.curPaperWin = new CurPaperComp();
         this.curPaperWin.x = 90;
         this.curPaperWin.y = 60 - 30;
         addChild(this.curPaperWin);
      }
      
      public function setPaperWin(param1:Object) : void
      {
         this.curPaperWin.setMyWinData(param1);
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      override public function get posHeight() : Number
      {
         return 475;
      }
   }
}

