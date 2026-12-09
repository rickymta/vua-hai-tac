package fashionRomm.mediator
{
   import fashionRomm.command.FashionRoomCommand;
   import fashionRomm.event.MyEvent;
   import fashionRomm.proxy.FashionRoomProxy;
   import fashionRomm.view.FashionRoomWindow;
   import fashionRomm.view.FashionShowGroup;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FashionRoomMediator extends PirateMediator
   {
      
      public static const NAME:String = "FashionRoomMediator";
      
      private var _fashionRommW:FashionRoomWindow;
      
      private var _fashionShowGroup:FashionShowGroup;
      
      private var userHtid:int;
      
      private var userHid:int;
      
      private var fashionArr:Array = [];
      
      private var model:Object;
      
      private var showFashionIdArr:Array = [];
      
      public function FashionRoomMediator(param1:Object = null)
      {
         this._fashionRommW = param1 as FashionRoomWindow;
         super(NAME,this._fashionRommW);
         this._fashionRommW.showHander = this.showHandler;
         this._fashionShowGroup = this._fashionRommW.fashionGroup;
         this._fashionShowGroup.addEventListener(FashionShowGroup.EVENT_CHANGE_FASHION,this.changeFashionHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.checkOver);
         sendNotification(NoticeConst.CS_UPDATA_FASHION_ROOM);
         this.upData(param1);
      }
      
      private function checkOver() : void
      {
         MainData.getInstance().bagData.bindSetter("currentGridItem",this.bagDataChangeHandler);
         this.bagDataChangeHandler(new Object());
      }
      
      private function bagDataChangeHandler(param1:Object) : void
      {
         if(param1 == null)
         {
            return;
         }
      }
      
      private function upData(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         this.fashionArr = [];
         if(param1 != null)
         {
            _loc2_ = param1.obj.info;
            for(_loc3_ in _loc2_)
            {
               _loc6_ = new Object();
               _loc6_.id = _loc3_;
               _loc6_.itemid = _loc2_[_loc3_].itemid;
               _loc6_.status = _loc2_[_loc3_].status;
               _loc6_.pos = _loc2_[_loc3_].pos;
               this.fashionArr.push(_loc6_);
            }
            this.showFashionIdArr = param1.obj.collect_ids;
            _loc4_ = int(param1.obj.cur_collect_id);
            _loc5_ = int(this.fashionArr.length);
            this.model = param1.model;
            this.userHtid = param1.model.htid;
            this.userHid = param1.model.hid;
            this._fashionRommW.fashionGroup.setData(this.showFashionIdArr,this.userHtid,this.model,_loc4_,true);
            this._fashionRommW.updataTxt(_loc5_,this.userHtid);
         }
      }
      
      private function changeFashionHandler(param1:MyEvent) : void
      {
         var _loc2_:int = int(param1.obj._fashionID);
         sendNotification(NoticeConst.CS_CHANGE_SHOWFASHION,{"fId":_loc2_});
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_UPDATA_FASHION_ROOM:
               _loc2_ = param1.getBody();
               _loc3_ = new Object();
               _loc3_.obj = _loc2_;
               _loc3_.model = this.model;
               this.upData(_loc3_);
               break;
            case NoticeConst.SC_CHANGE_SHOWFASHION:
               _loc4_ = param1.getBody();
               this._fashionRommW.fashionGroup.setData(this.showFashionIdArr,this.userHtid,this.model,_loc4_.fId,false);
               break;
            case NoticeConst.SC_FASHION_COMPOSITION:
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_UPDATA_FASHION_ROOM,NoticeConst.SC_CHANGE_SHOWFASHION,NoticeConst.SC_FASHION_COMPOSITION];
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new FashionRoomProxy());
         facade.registerCommand(NoticeConst.CS_UPDATA_FASHION_ROOM,FashionRoomCommand);
         facade.registerCommand(NoticeConst.CS_ADD_CARD_NUM,FashionRoomCommand);
         facade.registerCommand(NoticeConst.CS_CHANGE_SHOWFASHION,FashionRoomCommand);
         facade.registerCommand(NoticeConst.CS_FASHION_COMPOSITION,FashionRoomCommand);
      }
      
      override public function onRemove() : void
      {
         MainData.getInstance().bagData.unBindSetter("currentGridItem",this.bagDataChangeHandler);
         facade.removeProxy(FashionRoomProxy.NAME);
         facade.removeCommand(NoticeConst.CS_UPDATA_FASHION_ROOM);
         facade.removeCommand(NoticeConst.CS_ADD_CARD_NUM);
         facade.removeCommand(NoticeConst.CS_CHANGE_SHOWFASHION);
         facade.removeCommand(NoticeConst.CS_FASHION_COMPOSITION);
      }
   }
}

