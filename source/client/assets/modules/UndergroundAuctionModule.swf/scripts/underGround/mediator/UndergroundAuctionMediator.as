package underGround.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import underGround.command.UndergroundAuctionCommand;
   import underGround.proxy.UndergroundAuctionProxy;
   import underGround.view.UndergroundAuctionWin;
   import util.Globalization;
   
   public class UndergroundAuctionMediator extends PirateMediator
   {
      
      public static const NAME:String = "UndergroundAuctionMediator";
      
      private var underGroudAuctionWin:UndergroundAuctionWin;
      
      private var curArr:Array;
      
      public function UndergroundAuctionMediator(param1:Object = null)
      {
         super(NAME);
         this.underGroudAuctionWin = param1 as UndergroundAuctionWin;
         this.underGroudAuctionWin.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_UNDER_GROUND_AUCTION_GETINFO,false);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:Boolean = false;
         var _loc5_:Array = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_UNDER_GROUND_AUCTION_GETINFO:
               this.praseServerObj(param1.getBody());
               this.underGroudAuctionWin.curBidComp.setData(this.curArr);
               break;
            case NoticeConst.SC_UNDER_GROUND_ADD_PRICE:
               break;
            case NoticeConst.SC_UNDER_GROUND_HISTORY_BID:
               _loc2_ = param1.getBody();
               _loc3_ = _loc2_.dobj as Array;
               _loc4_ = Boolean(_loc2_.his);
               if(_loc4_)
               {
                  _loc5_ = this.histroyCompArr(_loc3_);
                  this.underGroudAuctionWin.bidHistoryComp.setData(_loc5_);
                  this.underGroudAuctionWin.showHisHandler();
               }
               else
               {
                  this.underGroudAuctionWin.initHis();
               }
               break;
            case NoticeConst.TO_ADDPRICE_BUYITEM:
               this.costGoldTiShi(NoticeConst.CS_UNDER_GROUND_ADD_PRICE,param1.getBody(),Globalization.getString("underGroundShop.2"));
               break;
            case NoticeConst.TO_START_ENTERPRICE:
               this.costGoldTiShi(NoticeConst.CS_UNDERGROUND_FIRSTPRICE,param1.getBody(),Globalization.getString("underGroundShop.1"));
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_UNDER_GROUND_AUCTION_GETINFO,NoticeConst.SC_UNDER_GROUND_ADD_PRICE,NoticeConst.SC_UNDER_GROUND_HISTORY_BID,NoticeConst.TO_ADDPRICE_BUYITEM,NoticeConst.SC_UNDERGROUND_FIRSTPRICE,NoticeConst.TO_START_ENTERPRICE];
      }
      
      private function costGoldTiShi(param1:String, param2:Object, param3:String) : void
      {
         var _confirmPOP:Function;
         var noteStr:String = param1;
         var sendObj:Object = param2;
         var tipStr:String = param3;
         var cost:int = int(sendObj.addGold);
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_UNDERGROUND_AUCTION))
         {
            sendNotification(noteStr,sendObj);
         }
         else
         {
            _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
            {
               var pop:ConfirmSwitchShowWindow = null;
               var dt:Array = null;
               var _check:Function = null;
               var _confirmCallback:Function = null;
               var popTXT:String = param1;
               var note:String = param2;
               var node:int = param3;
               var onlyName:String = param4;
               _check = function():void
               {
                  dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                  sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
               };
               _confirmCallback = function():void
               {
                  sendNotification(noteStr,sendObj);
               };
               pop = PopUpCenter.confirmSwitchShowWin(underGroudAuctionWin as UISprite,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
            };
            _confirmPOP(StringUtil.substitute(tipStr,cost),noteStr,CloseNoticeFuncNode.NODE_UNDERGROUND_AUCTION);
         }
      }
      
      private function histroyCompArr(param1:Array) : Array
      {
         var obj:Object = null;
         var t:String = null;
         var curId:String = null;
         var itemCurStr:String = null;
         var itemArr:Array = null;
         var arr:Array = param1;
         var reArr:Array = [];
         var i:int = 0;
         while(i < arr.length)
         {
            obj = new Object();
            obj = arr[i];
            for(t in arr[i])
            {
               if(arr[i][t].current_top_price != 0)
               {
                  curId = arr[i][t].index_id;
                  itemCurStr = XmlManager.underGroundItemXml.children().(@sell_item == curId).attribute("item");
                  itemArr = itemCurStr.split("|");
                  arr[i][t].item_id = itemArr[0];
                  arr[i][t].num = itemArr[1];
                  reArr.push(arr[i][t]);
               }
            }
            i++;
         }
         return reArr;
      }
      
      public function praseServerObj(param1:Object) : Array
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:Object = null;
         var _loc2_:Object = new Object();
         this.curArr = [];
         for(_loc3_ in param1.iteminfo)
         {
            _loc2_ = param1.iteminfo[_loc3_];
         }
         for(_loc4_ in _loc2_)
         {
            _loc5_ = new Object();
            _loc5_.id = _loc4_;
            _loc5_.index_id = _loc2_[_loc4_].index_id;
            _loc5_.item_id = _loc2_[_loc4_].item_id;
            _loc5_.num = _loc2_[_loc4_].num;
            _loc5_.server_id = _loc2_[_loc4_].server_id;
            _loc5_.uuid = _loc2_[_loc4_].uuid;
            _loc5_.server_name = _loc2_[_loc4_].server_name;
            _loc5_.uname = _loc2_[_loc4_].uname;
            _loc5_.start_price = _loc2_[_loc4_].start_price;
            _loc5_.current_top_price = _loc2_[_loc4_].current_top_price;
            _loc5_.current_auction = param1.userinfo[_loc4_].current_auction;
            _loc5_.myUuid = param1.userinfo[_loc4_].uuid;
            this.curArr.push(_loc5_);
         }
         return this.curArr;
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new UndergroundAuctionProxy());
         facade.registerCommand(NoticeConst.CS_UNDER_GROUND_AUCTION_GETINFO,UndergroundAuctionCommand);
         facade.registerCommand(NoticeConst.CS_UNDER_GROUND_ADD_PRICE,UndergroundAuctionCommand);
         facade.registerCommand(NoticeConst.CS_UNDER_GROUND_HISTORY_BID,UndergroundAuctionCommand);
         facade.registerCommand(NoticeConst.CS_UNDERGROUND_FIRSTPRICE,UndergroundAuctionCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(UndergroundAuctionProxy.NAME);
         facade.removeCommand(NoticeConst.CS_UNDER_GROUND_AUCTION_GETINFO);
         facade.removeCommand(NoticeConst.CS_UNDER_GROUND_ADD_PRICE);
         facade.removeCommand(NoticeConst.CS_UNDER_GROUND_HISTORY_BID);
         facade.removeCommand(NoticeConst.CS_UNDERGROUND_FIRSTPRICE);
      }
   }
}

