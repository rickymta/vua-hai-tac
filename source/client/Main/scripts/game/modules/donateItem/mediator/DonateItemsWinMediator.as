package game.modules.donateItem.mediator
{
   import game.data.PirateMediator;
   import game.events.BaseEvent;
   import game.modules.donateItem.win.DonateItemsWin;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DonateItemsWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.donateItem.mediator.DonateItemsWinMediator";
      
      private var _win:DonateItemsWin;
      
      private var _arrItem:Array = [];
      
      public function DonateItemsWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._win = param1 as DonateItemsWin;
         this._win.showHander = this.showHandler;
         this._win.addEventListener("DonateItem",this.enterDonatePanel);
         this._win.addEventListener("ItemDonate",this.onClickItem);
      }
      
      private function showHandler(param1:Object) : void
      {
         this._arrItem = [];
         this._win.x = 210;
         this._win.y = 130;
         this._win.donateNum.text = param1.donateNum;
         this._win.surplusBuyNum = param1.buyNum;
         this._win.curLevel = param1.level;
         this._win.donateNum.textColor = 65280;
         this._win.curDonateNum.text = "0";
         this._win.freshDataItem(this._arrItem);
      }
      
      private function onClickItem(param1:BaseEvent) : void
      {
         this._arrItem.splice(this._arrItem.indexOf(param1.data),1);
         this._win.freshDataItem(this._arrItem);
         sendNotification(NoticeConst.DONATERETURN,param1.data);
      }
      
      private function enterDonatePanel(param1:BaseEvent) : void
      {
         var _loc2_:Object = this.checkItem(param1.data);
         if(_loc2_)
         {
            this._arrItem.push(_loc2_);
         }
         else
         {
            this._arrItem.push(param1.data);
         }
         this._win.freshDataItem(this._arrItem);
      }
      
      private function checkItem(param1:Object) : Object
      {
         var _loc2_:Boolean = false;
         var _loc3_:Object = null;
         for each(_loc3_ in this._arrItem)
         {
            if(param1.slotItem.item.item_id == _loc3_.slotItem.item.item_id)
            {
               this._arrItem.splice(this._arrItem.indexOf(_loc3_),1);
               _loc3_.num += param1.num;
               _loc2_ = true;
               break;
            }
         }
         if(_loc2_)
         {
            return _loc3_;
         }
         return null;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ALLBLUE_DONATE_SELECT_ITEM,NoticeConst.SC_ALLBLUE_DONATE_ITEM,NoticeConst.SC_ALLBLUE_DONATE_ITEM_NUM,NoticeConst.SC_ALLBLUE_DONATE_ITEM_BUY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         _loc2_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_ALLBLUE_DONATE_SELECT_ITEM:
               _loc3_ = this.checkItem(_loc2_);
               if(_loc3_)
               {
                  this._arrItem.push(_loc3_);
               }
               else
               {
                  this._arrItem.push(_loc2_);
               }
               this._win.freshDataItem(this._arrItem);
               break;
            case NoticeConst.SC_ALLBLUE_DONATE_ITEM:
               this._arrItem.splice(0,this._arrItem.length);
               this._win.freshDataItem(this._arrItem);
               break;
            case NoticeConst.SC_ALLBLUE_DONATE_ITEM_NUM:
               this._win.donateNum.text = _loc2_.surplusNum;
               this._win.curLevel = int(_loc2_.level);
               break;
            case NoticeConst.SC_ALLBLUE_DONATE_ITEM_BUY:
               this._win.surplusBuyNum = int(_loc2_);
         }
      }
   }
}

