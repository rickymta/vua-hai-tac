package challenge.mvc.view
{
   import challenge.mvc.view.ui.MemberItem;
   import challenge.mvc.view.utils.GL;
   import challenge.mvc.view.utils.TextureName;
   import flash.events.Event;
   import game.data.user.RolesManager;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class PointsTopWin extends PopUpWindow
   {
      
      public static const NAME:String = "challenge.mvc.view.PointsTopWin";
      
      public const EVENT_PAGE_CHANGE:String = "eventPageChange";
      
      public const EVENT_CLOSE:String = "eventClose";
      
      private var _memberList:Array;
      
      private var _page:PageNavigator;
      
      private var _myRankNum:Label;
      
      public function PointsTopWin()
      {
         var _loc12_:MemberItem = null;
         var _loc16_:UISkin = null;
         super(396,406);
         isLive = false;
         setTitleImageData(UIManager.getUISkin(TextureName.POINTS_TOP_TITLE).bitmapData);
         var _loc1_:UISkin = pane.addChild(UIManager.getUISkin(TextureName.POINTS_TOP_BG)) as UISkin;
         _loc1_.x = 6;
         _loc1_.setSize(375,352);
         var _loc2_:Label = pane.addChild(new Label(Globalization.getString(GL.RANKING),TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc2_.x = 16;
         var _loc3_:Label = pane.addChild(new Label(Globalization.getString(GL.USER_NAME),TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc3_.x = 72;
         var _loc4_:Label = pane.addChild(new Label(Globalization.getString(GL.POINTS),TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc4_.x = 172;
         var _loc5_:Label = pane.addChild(new Label(Globalization.getString(GL.GUILD),TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc5_.x = 255;
         var _loc6_:Label = pane.addChild(new Label(Globalization.getString(GL.GROUP),TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc6_.x = 343;
         _loc2_.y = _loc3_.y = _loc4_.y = _loc5_.y = _loc6_.y = 10;
         var _loc7_:int = 0;
         while(_loc7_ < 10)
         {
            _loc16_ = pane.addChild(UIManager.getUISkin(TextureName.TEXT_BG)) as UISkin;
            _loc16_.x = 10;
            _loc16_.y = 24 * _loc7_ + 34;
            _loc16_.setSize(364,24);
            _loc7_++;
         }
         var _loc8_:UISkin = pane.addChild(UIManager.getUISkin(TextureName.SPLIT_VERTICAL)) as UISkin;
         _loc8_.x = 46;
         var _loc9_:UISkin = pane.addChild(UIManager.getUISkin(TextureName.SPLIT_VERTICAL)) as UISkin;
         _loc9_.x = 146;
         var _loc10_:UISkin = pane.addChild(UIManager.getUISkin(TextureName.SPLIT_VERTICAL)) as UISkin;
         _loc10_.x = 226;
         var _loc11_:UISkin = pane.addChild(UIManager.getUISkin(TextureName.SPLIT_VERTICAL)) as UISkin;
         _loc11_.x = 337;
         _loc8_.y = _loc9_.y = _loc10_.y = _loc11_.y = 8;
         _loc8_.height = _loc9_.height = _loc10_.height = _loc11_.height = 265;
         this._memberList = [];
         var _loc13_:int = 0;
         while(_loc13_ < 10)
         {
            _loc12_ = pane.addChild(new MemberItem()) as MemberItem;
            _loc12_.x = 12;
            _loc12_.y = 24 * _loc13_ + 36;
            this._memberList[this._memberList.length] = _loc12_;
            _loc13_++;
         }
         this._page = pane.addChild(new PageNavigator()) as PageNavigator;
         this._page.x = 130;
         this._page.y = 280;
         this._page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
         this._page.totalPage = 10;
         var _loc14_:UISkin = pane.addChild(UIManager.getUISkin(TextureName.TEXT_BG)) as UISkin;
         _loc14_.x = 15;
         _loc14_.y = 310;
         _loc14_.setSize(353,30);
         var _loc15_:Label = pane.addChild(new Label(Globalization.getString(GL.MY_RANKING),TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc15_.x = 110;
         this._myRankNum = pane.addChild(new Label("",TextFormatLib.format_verdana_0xffed89_14px)) as Label;
         this._myRankNum.x = 205;
         _loc15_.y = this._myRankNum.y = 315;
      }
      
      private function onPageChangeHandler(param1:PageNavigatorEvent) : void
      {
         dispatchEvent(new Event(this.EVENT_PAGE_CHANGE));
      }
      
      override public function close() : void
      {
         this._page.removeEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
         dispatchEvent(new Event(this.EVENT_CLOSE));
         super.close();
      }
      
      public function setMyRankNum(param1:String) : void
      {
         this._myRankNum.text = param1;
      }
      
      public function setRankData(param1:Array, param2:int) : int
      {
         var _loc3_:MemberItem = null;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         while(_loc7_ < 10)
         {
            _loc3_ = MemberItem(this._memberList[_loc7_]);
            if(param1[_loc7_] != null)
            {
               _loc3_.visible = true;
               _loc4_ = UrlManager.getSexUrl(RolesManager.instance.getSexIsMan(int(param1[_loc7_].utid)));
               _loc5_ = (this._page.currentPage - 1) * 10 + _loc7_ + 1;
               _loc3_.setValues(param1[_loc7_].uid,param1[_loc7_].guild_id,param1[_loc7_].guild_name,param1[_loc7_].integral,param1[_loc7_].uname,param1[_loc7_].level,_loc5_,UrlManager.getGroupByID(param1[_loc7_].group_id),_loc4_);
               if(param1[_loc7_].uid == param2)
               {
                  _loc6_ = _loc5_;
               }
            }
            else
            {
               _loc3_.visible = false;
            }
            _loc7_++;
         }
         return _loc6_;
      }
      
      public function get page() : PageNavigator
      {
         return this._page;
      }
   }
}

