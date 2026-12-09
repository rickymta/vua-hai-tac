package friend.view.component
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.modules.MenuInfo;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class RecommendWindow extends PopUpWindow
   {
      
      public static const NAME:String = "RecommendWindow";
      
      private var addFriendBtn:Button;
      
      private var pageNavigator:PageNavigator;
      
      private const MAX:int = 10;
      
      private var theY:int = 8;
      
      private var theHeight:int = 28;
      
      private var friendList:Array;
      
      private var recommendList:Array;
      
      private var selectItem:FriendsItem;
      
      public function RecommendWindow()
      {
         var _loc2_:int = 0;
         var _loc3_:FriendsItem = null;
         super(200,390);
         this.isLive = true;
         this.title = Globalization.getString("friend.23");
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 2;
         _loc1_.y = 2;
         _loc1_.width = 185;
         _loc1_.height = 320;
         pane.addChild(_loc1_);
         this.addFriendBtn = new Button(Globalization.getString("friend.24"),null,90,UIManager.getMultiUISkin("btn_topMenu"));
         this.addFriendBtn.x = 50;
         this.addFriendBtn.y = 325;
         this.addFriendBtn.setTextOffset(0,-2);
         this.addFriendBtn.addEventListener(MouseEvent.CLICK,this.onAddFriendHandler);
         pane.addChild(this.addFriendBtn);
         this.pageNavigator = new PageNavigator();
         this.pageNavigator.x = 50;
         this.pageNavigator.y = 290;
         this.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
         pane.addChild(this.pageNavigator);
         this.friendList = [];
         while(_loc2_ < this.MAX)
         {
            _loc3_ = new FriendsItem();
            _loc3_.x = 8;
            _loc3_.y = this.theY + _loc2_ * this.theHeight;
            pane.addChild(_loc3_);
            _loc3_.visible = false;
            this.friendList[this.friendList.length] = _loc3_;
            _loc2_ += 1;
         }
         this.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         this.showHander = this.showHandler;
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Point = null;
         if(this.friendList.indexOf(param1.target.parent) != -1)
         {
            if(this.selectItem != null)
            {
               this.selectItem.selected = false;
            }
            _loc2_ = this.friendList.indexOf(param1.target.parent);
            this.selectItem = this.friendList[_loc2_] as FriendsItem;
            this.selectItem.selected = true;
            UserBaseInfoGroup.instance.addUserBaseInfo(this.selectItem.userID,this.selectItem.userName);
            _loc3_ = param1.target.parent.localToGlobal(new Point(param1.localX,param1.localY));
            MenuInfo.show(_loc3_.x,_loc3_.y,this.selectItem.userID,[1,3]);
         }
      }
      
      public function setDate(param1:Array, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:FriendsItem = null;
         if(this.selectItem != null)
         {
            this.selectItem.selected = false;
            this.selectItem = null;
         }
         var _loc3_:int = Math.ceil(param2 / this.MAX);
         _loc3_ = _loc3_ <= 0 ? 1 : _loc3_;
         if(this.pageNavigator.currentPage > _loc3_)
         {
            --this.pageNavigator.currentPage;
            this.resetRecommend();
            return;
         }
         this.pageNavigator.totalPage = _loc3_;
         this.recommendList = [];
         while(_loc4_ < this.MAX)
         {
            _loc5_ = this.friendList[_loc4_];
            if(param1[_loc4_])
            {
               this.recommendList[_loc4_] = param1[_loc4_].uid;
               _loc5_.setItemInfo(param1[_loc4_].uid,param1[_loc4_].uname,param1[_loc4_].status == 1 ? true : false,int(param1[_loc4_].utid),int(param1[_loc4_].level));
               _loc5_.visible = true;
            }
            else
            {
               _loc5_.visible = false;
            }
            _loc4_ += 1;
         }
      }
      
      private function onPageChangeHandler(param1:PageNavigatorEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.FRIEND_RECOMMEND,this.getFriendByPage());
      }
      
      private function onAddFriendHandler(param1:MouseEvent) : void
      {
         if(this.recommendList.length == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("friend.26")});
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.ADD_FRIENDBYRECOMMEND,this.recommendList);
      }
      
      private function showHandler(param1:Object) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.FRIEND_RECOMMEND,this.getFriendByPage());
      }
      
      private function getFriendByPage() : Array
      {
         return [(this.pageNavigator.currentPage - 1) * this.MAX,this.MAX];
      }
      
      public function resetRecommend() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.FRIEND_RECOMMEND,this.getFriendByPage());
      }
   }
}

