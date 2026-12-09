package Sweepstakes.view
{
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class UnionShopRewardLookWin extends PopUpWindow
   {
      
      public static const NAME:String = "UnionShopRewardLookWin";
      
      private var mView:MysteryViewSp;
      
      public function UnionShopRewardLookWin()
      {
         super(327,245);
         this.title = Globalization.getString("sweepStakes.21");
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.width = 305;
         _loc1_.height = 190;
         _loc1_.y = 40;
         _loc1_.x = 10;
         addChild(_loc1_);
         this.mView = new MysteryViewSp();
         this.mView.y = -28;
         addChild(this.mView);
      }
      
      override public function show(param1:Object) : void
      {
         this.mView.initXml(int(param1));
      }
      
      override public function dispose() : void
      {
         this.mView.dispose();
         super.dispose();
      }
      
      override public function get posHeight() : Number
      {
         return 350;
      }
   }
}

