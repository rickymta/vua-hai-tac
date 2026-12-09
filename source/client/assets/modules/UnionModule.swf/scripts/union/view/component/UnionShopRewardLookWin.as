package union.view.component
{
   import flash.events.Event;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   
   public class UnionShopRewardLookWin extends PopUpWindow
   {
      
      public static const NAME:String = "UnionShopRewardLookWin";
      
      private var tab:TabPane;
      
      private var mView:MysteryViewSp;
      
      private var uShopView:UnionShopShowView;
      
      public function UnionShopRewardLookWin()
      {
         var _loc5_:String = null;
         var _loc6_:Array = null;
         super(450,330);
         this.title = Globalization.getString("unionShop.30");
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         addChild(_loc1_);
         this.tab = new TabPane([Globalization.getString("unionShop.2"),Globalization.getString("unionShop.1")],0,75,20);
         this.tab.Gap = 0;
         this.tab.x = 12;
         this.tab.y = 50;
         addChild(this.tab);
         _loc1_.setSize(310,this.tab.height);
         _loc1_.x = 3;
         _loc1_.y = this.tab.y - 25;
         this.tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.width = 425;
         _loc2_.height = 245;
         _loc2_.y = 60;
         _loc2_.x = 10;
         addChild(_loc2_);
         this.mView = new MysteryViewSp();
         this.mView.y = -2;
         addChild(this.mView);
         this.uShopView = new UnionShopShowView();
         addChild(this.uShopView);
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < XmlManager.unionShopLevelXml.children().length())
         {
            _loc5_ = XmlManager.unionShopLevelXml.children()[_loc4_].attribute("show_shopitems");
            _loc6_ = _loc5_.split("|");
            _loc3_[_loc4_] = _loc6_;
            _loc4_++;
         }
         this.uShopView.initShowItem(_loc3_);
         this.uShopView.viewBox.refresh();
         this.uShopView.visible = false;
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         if(this.tab.selectedIndex == 0)
         {
            this.mView.visible = true;
            this.uShopView.visible = false;
         }
         else if(this.tab.selectedIndex == 1)
         {
            this.uShopView.visible = true;
            this.mView.visible = false;
         }
      }
      
      override public function dispose() : void
      {
         this.mView.dispose();
         this.uShopView.dispose();
         super.dispose();
      }
      
      override public function get posHeight() : Number
      {
         return 350;
      }
   }
}

