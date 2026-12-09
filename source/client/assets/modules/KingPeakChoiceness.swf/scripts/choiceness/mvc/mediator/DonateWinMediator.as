package choiceness.mvc.mediator
{
   import choiceness.mvc.proxy.UserFightInfo;
   import choiceness.mvc.view.donate.DonateWin;
   import flash.events.Event;
   import game.data.PirateMediator;
   import game.events.BaseEvent;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DonateWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "DonateWindowMediator";
      
      private var arr:Array = [];
      
      public function DonateWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
         this.getView().addEventListener("DonateItem",this.enterDonatePanel);
         this.getView().addEventListener("ItemDonate",this.onClickItem);
         this.getView().addEventListener("CONFIRMFUN",this.onCllear);
      }
      
      private function show(param1:Object) : void
      {
         this.arr = [];
         this.getView().x = 210;
         this.getView().y = 130;
         this.getView().freshDataItem(this.arr);
         this.getView().setData(param1 as UserFightInfo);
      }
      
      private function onCllear(param1:Event) : void
      {
      }
      
      private function onClickItem(param1:BaseEvent) : void
      {
         this.arr.splice(this.arr.indexOf(param1.data),1);
         this.getView().freshDataItem(this.arr);
         sendNotification(NoticeConst.DONATERETURN,param1.data);
      }
      
      private function enterDonatePanel(param1:BaseEvent) : void
      {
         var _loc2_:Object = this.checkItem(param1.data);
         if(_loc2_)
         {
            this.arr.push(_loc2_);
         }
         else
         {
            this.arr.push(param1.data);
         }
         this.getView().freshDataItem(this.arr);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.DONATEPANEL,NoticeConst.DEVIL_FRUIT_TREE_CONTRIBUTE_BY_ITEM,NoticeConst.SC_KINGPEAK_CHOICENESS_GETGIFT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.DONATEPANEL:
               _loc2_ = param1.getBody();
               _loc3_ = this.checkItem(_loc2_);
               if(_loc3_)
               {
                  this.arr.push(_loc3_);
               }
               else
               {
                  this.arr.push(_loc2_);
               }
               this.getView().freshDataItem(this.arr);
               break;
            case NoticeConst.DEVIL_FRUIT_TREE_CONTRIBUTE_BY_ITEM:
               this.arr.splice(0,this.arr.length);
               this.getView().freshDataItem(this.arr);
               break;
            case NoticeConst.SC_KINGPEAK_CHOICENESS_GETGIFT:
               this.arr = [];
               this.getView().freshDataItem(this.arr);
               this.getView().close();
         }
      }
      
      private function checkItem(param1:Object) : Object
      {
         var _loc2_:Boolean = false;
         var _loc3_:Object = null;
         for each(_loc3_ in this.arr)
         {
            if(param1.slotItem.item.item_id == _loc3_.slotItem.item.item_id)
            {
               this.arr.splice(this.arr.indexOf(_loc3_),1);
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
      
      public function getView() : DonateWin
      {
         return this.viewComponent as DonateWin;
      }
   }
}

