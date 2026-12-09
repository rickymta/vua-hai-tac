package mediator
{
   import game.events.PageNavigatorEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import view.TopItem;
   import view.TowerList;
   
   public class TopListMediator extends Mediator
   {
      
      public static const NAME:String = "TopListMediator";
      
      private var topList:Object;
      
      private var currentPage:int = 1;
      
      public function TopListMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [TowerFightNotifications.INI_TOWER_TOP_LIST_COMPONENT,TowerFightNotifications.REFRESH_TOWER_TOP_LIST_COMPONENT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case TowerFightNotifications.INI_TOWER_TOP_LIST_COMPONENT:
               this.intTowerList(_loc2_);
               break;
            case TowerFightNotifications.REFRESH_TOWER_TOP_LIST_COMPONENT:
         }
      }
      
      public function intTowerList(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:TopItem = null;
         if(param1.data == null)
         {
            return;
         }
         this.topList = param1.data.list;
         if(this.topList == null || this.topList.length == 0)
         {
            return;
         }
         this.getView().showData(this.topList[0]);
         this.getView().myRank.text = param1.data.myItem.index;
         this.setUI(this.topList);
         if(this.topList.length > 3)
         {
            _loc2_ = 1;
            while(_loc2_ < 4)
            {
               _loc3_ = new TopItem();
               _loc3_.x = 24;
               _loc3_.y = 210 + _loc3_.height;
               _loc3_.setData(this.topList[_loc2_],_loc2_ + 1);
               this.getView().heroList.addChild(_loc3_);
               _loc2_++;
            }
         }
         else
         {
            _loc2_ = 1;
            while(_loc2_ < this.topList.length)
            {
               _loc3_ = new TopItem();
               _loc3_.x = 24;
               _loc3_.y = 210 + _loc3_.height;
               _loc3_.setData(this.topList[_loc2_],_loc2_ + 1);
               this.getView().heroList.addChild(_loc3_);
               _loc2_++;
            }
         }
         this.getView().pageNavigator_btn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         var _loc5_:TopItem = null;
         this.currentPage = param1.currentPage;
         var _loc2_:int = 3;
         var _loc3_:int = (this.currentPage - 1) * _loc2_;
         while(this.getView().heroList.numChildren > 0)
         {
            this.getView().heroList.removeChildAt(0);
         }
         var _loc4_:int = 1;
         while(_loc4_ < 4)
         {
            if(this.topList.length <= _loc3_ + _loc4_)
            {
               break;
            }
            _loc5_ = new TopItem();
            _loc5_.x = 24;
            _loc5_.y = 210 + _loc5_.height;
            _loc5_.setData(this.topList[_loc3_ + _loc4_],_loc3_ + _loc4_ + 1);
            this.getView().heroList.addChild(_loc5_);
            _loc4_++;
         }
      }
      
      public function setUI(param1:Object) : void
      {
         var _loc2_:Number = Math.ceil((param1.length - 1) / 3);
         if(this.currentPage == 0)
         {
            this.currentPage = 1;
         }
         this.getView().pageNavigator_btn.init(this.currentPage,_loc2_);
      }
      
      public function getView() : TowerList
      {
         return this.viewComponent as TowerList;
      }
   }
}

