package scorechangegoods.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.events.PageNavigatorEvent;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.ui.control.list.TileList;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import scorechangegoods.view.ScoreChangeGoodsModule;
   import scorechangegoods.view.ScoreChangeGoodsMouseTabButton;
   import util.Globalization;
   
   public class ScoreChangeGoodsMediator extends PirateMediator
   {
      
      public static const NAME:String = "ScoreChangeGoodsMediator";
      
      private var page:int = 1;
      
      private var per:int = 12;
      
      private var shopArr:Array = [];
      
      private const shops:Array = [];
      
      private var shopListMax:int;
      
      private var shopListLen:uint;
      
      private var currentTabValue:int;
      
      private var hasItemIdArr:Array = [];
      
      public function ScoreChangeGoodsMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         (param2 as ScoreChangeGoodsModule).showHander = this.showHander;
         this.doInit();
      }
      
      private function doInit() : void
      {
         var _loc4_:XML = null;
         var _loc6_:Array = null;
         var _loc7_:String = null;
         var _loc8_:ScoreChangeGoodsMouseTabButton = null;
         var _loc9_:Array = null;
         var _loc1_:String = this.timeStr(XmlManager.jieri_shop.children()[0].@startTime);
         var _loc2_:String = this.timeStr(XmlManager.jieri_shop.children()[0].@endTime);
         var _loc3_:String = StringUtil.substitute(Globalization.getString("change.6"),_loc1_,_loc2_);
         (this.viewComponent as ScoreChangeGoodsModule).timeLabel.text = _loc3_;
         (this.viewComponent as ScoreChangeGoodsModule).introLabel.text = Globalization.getString("change.8");
         (this.viewComponent as ScoreChangeGoodsModule).page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
         var _loc5_:Array = [];
         for each(_loc4_ in XmlManager.huodong_jifen.children())
         {
            if(int(_loc4_.@score.toString()))
            {
               _loc5_.push({
                  "id":int(_loc4_.@id.toString),
                  "opration":_loc4_.@opration.toString(),
                  "score":_loc4_.@score.toString()
               });
            }
         }
         ((this.viewComponent as ScoreChangeGoodsModule).jifenList as TileList).addItems(_loc5_,this.hasItemIdArr);
         _loc6_ = XmlManager.jieri_shop.children()[0].@exchange_items.split(",");
         for each(_loc7_ in _loc6_)
         {
            _loc9_ = _loc7_.split("|");
            this.shops.push({
               "goodsId":int(_loc9_[0]),
               "name":_loc9_[0],
               "value":_loc9_[1],
               "index":int(_loc9_[2])
            });
         }
         this.currentTabValue = (this.viewComponent as ScoreChangeGoodsModule).tabBtns[0].para;
         for each(_loc8_ in (this.viewComponent as ScoreChangeGoodsModule).tabBtns)
         {
            _loc8_.addEventListener(ButtonEvent.Button_turnOn,this.mouseClickGpButton);
         }
         ((this.viewComponent as ScoreChangeGoodsModule).tabBtns[0] as ScoreChangeGoodsMouseTabButton).dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         (this.viewComponent as ScoreChangeGoodsModule).bg3.height = 5 + Math.ceil(_loc5_.length / 3) * 22;
         (this.viewComponent as ScoreChangeGoodsModule).downArea.y = 10 + 165 + Math.ceil(_loc5_.length / 3) * 22;
         (this.viewComponent as ScoreChangeGoodsModule).bg2.height = 330 + 22 * Math.ceil(_loc5_.length / 3);
         (this.viewComponent as ScoreChangeGoodsModule).height = 492 + 22 * Math.ceil(_loc5_.length / 3);
      }
      
      protected function mouseClickGpButton(param1:Event) : void
      {
         var _loc2_:ScoreChangeGoodsMouseTabButton = param1.currentTarget as ScoreChangeGoodsMouseTabButton;
         this.currentTabValue = int(_loc2_.para);
         this.showShops(1);
      }
      
      private function onPageChangeHandler(param1:PageNavigatorEvent) : void
      {
         this.showShops(param1.currentPage);
      }
      
      private function showShops(param1:int) : void
      {
         var startIndex:int;
         var arr:Array;
         var i:int;
         var cur:Object = null;
         var len:int = 0;
         var rideId:int = 0;
         var dressInfoStr:String = null;
         var userCurArr:Array = null;
         var lastArr:Array = null;
         var t:int = 0;
         var curT:Array = null;
         var obj:Object = null;
         var userTid:int = 0;
         var dressDecrationId:int = 0;
         var page:int = param1;
         var shops1:Array = [];
         for each(cur in this.shops)
         {
            if(cur.index == this.currentTabValue || this.currentTabValue == 0)
            {
               shops1.push(cur);
            }
         }
         this.shopListLen = shops1.length;
         this.shopListMax = Math.ceil(this.shopListLen / this.per);
         len = int(shops1.length);
         if(page < 1 || page > this.shopListMax)
         {
            return;
         }
         this.page = page;
         startIndex = (page - 1) * this.per;
         arr = shops1.slice(startIndex,Math.min(len,startIndex + this.per));
         (this.viewComponent as ScoreChangeGoodsModule).page.init(page,this.shopListMax);
         ((this.viewComponent as ScoreChangeGoodsModule).shopList as TileList).clearAll();
         i = 0;
         while(i < arr.length)
         {
            if(arr[i].index == 5)
            {
               rideId = int(XmlManager.itemsConf.children().item.(@id == arr[i].goodsId).attribute("use_getItem"));
               arr[i].judeId = int(rideId);
            }
            if(arr[i].index == 6)
            {
               dressInfoStr = XmlManager.itemsConf.children().item.(@id == arr[i].goodsId).attribute("use_getHtiditem_num");
               userCurArr = dressInfoStr.split(",");
               lastArr = [];
               t = 0;
               while(t < userCurArr.length)
               {
                  curT = [];
                  curT = userCurArr[t].split("|");
                  obj = new Object();
                  obj.umid = curT[0];
                  obj.uitemid = curT[1];
                  obj.uitemNum = curT[2];
                  userTid = int(MainData.getInstance().groupData.roleModle.htid);
                  if(userTid == int(curT[0]))
                  {
                     arr[i].judeId = int(curT[1]);
                     break;
                  }
                  t++;
               }
            }
            if(arr[i].index == 7)
            {
               dressDecrationId = int(XmlManager.itemsConf.children().item.(@id == arr[i].goodsId).attribute("use_getMountsDecoration"));
               arr[i].judeId = dressDecrationId;
            }
            i++;
         }
         ((this.viewComponent as ScoreChangeGoodsModule).shopList as TileList).addItems(arr,this.hasItemIdArr);
      }
      
      private function onLeft() : void
      {
         this.showShops(this.page - 1);
      }
      
      private function onRight() : void
      {
         this.showShops(this.page + 1);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return super.listNotificationInterests().concat([NoticeConst.SC_CHANGE_GOODS_GET,NoticeConst.SC_CHANGE_GOODS_BUY]);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case NoticeConst.SC_CHANGE_GOODS_GET:
               if(this.hasItemIdArr.length > 0)
               {
                  this.hasItemIdArr = [];
               }
               _loc2_ = new Object();
               _loc2_ = param1.getBody();
               _loc3_ = int(_loc2_.point);
               (this.viewComponent as ScoreChangeGoodsModule).scoreUic.text = _loc3_.toString();
               this.getHasArr(_loc2_.copetinfo);
               this.getHasArr(_loc2_.petinfo);
               this.getHasArr(_loc2_.titleinfo,true);
               this.getHasArr(_loc2_.dressinfo);
               this.getHasArr(_loc2_.horsedecorationinfo);
               this.getHasArr(_loc2_.rideinfo);
               this.showShops(1);
               break;
            case NoticeConst.SC_CHANGE_GOODS_BUY:
               (this.viewComponent as ScoreChangeGoodsModule).scoreUic.text = param1.getBody().toString();
         }
      }
      
      private function getHasArr(param1:Array, param2:Boolean = false) : void
      {
         var titArr:Array = null;
         var t:int = 0;
         var tId:int = 0;
         var i:int = 0;
         var curArr:Array = param1;
         var isTitle:Boolean = param2;
         if(isTitle)
         {
            titArr = [];
            t = 0;
            while(t < curArr.length)
            {
               tId = int(XmlManager.titleXML.children().(@titleID == int(curArr[t])).attribute("item_id"));
               if(tId != 0)
               {
                  titArr.push(tId);
               }
               t++;
            }
            this.getHasArr(titArr,false);
         }
         else
         {
            i = 0;
            while(i < curArr.length)
            {
               this.hasItemIdArr.push(curArr[i]);
               i++;
            }
         }
      }
      
      private function showHander(param1:* = null) : void
      {
         checkDataAvialable(this.start);
      }
      
      private function start() : void
      {
         this.facade.sendNotification(NoticeConst.CS_CHANGE_GOODS_GET);
      }
      
      private function timeStr(param1:String) : String
      {
         var _loc2_:int = int(param1.substr(0,4));
         var _loc3_:int = int(param1.substr(4,2));
         var _loc4_:int = int(param1.substr(6,2));
         var _loc5_:String = param1.substr(8,2);
         var _loc6_:String = param1.substr(10,2);
         var _loc7_:String = param1.substr(12,2);
         return StringUtil.substitute(Globalization.getString("change.7"),_loc2_,_loc3_,_loc4_,_loc5_,_loc6_,_loc7_);
      }
   }
}

