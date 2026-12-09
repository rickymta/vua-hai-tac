package discountpromotionsmodule.mvc.model
{
   import discountpromotionsmodule.mvc.model.vo.DataVO;
   import discountpromotionsmodule.mvc.model.vo.GoodVO;
   import discountpromotionsmodule.mvc.view.utils.GL;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.ModelUtilities;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "discountpromotionsmodule.mvc.model.DataProxy";
      
      private var _dataVO:DataVO = new DataVO();
      
      public function DataProxy()
      {
         this._dataVO.singlePageShowMax = 6;
         super(NAME);
      }
      
      public function dataCommonReady() : void
      {
         (facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy).enter();
      }
      
      private function _xmlConfig(param1:int) : void
      {
         var durationID:Array;
         var xmlList:XMLList = null;
         var node:XML = null;
         var startTime:Number = NaN;
         var endTime:Number = NaN;
         var nowTime:Number = NaN;
         var i:int = 0;
         var eventStartTime:String = null;
         var eventEndTime:String = null;
         var startTimeArray:Array = null;
         var closeTimeArray:Array = null;
         var level:Array = null;
         var levelGoods:Array = null;
         var goods:Array = null;
         var goodVO:GoodVO = null;
         var goodsVOArray:Array = null;
         var discount:Number = NaN;
         var buyLimit:Array = null;
         var index:int = 0;
         var duration:Number = NaN;
         var buyLevel:int = param1;
         xmlList = XmlManager.discount_activity.children();
         nowTime = Number(TimeManager.getInstance().getTime());
         i = xmlList.length() - 1;
         while(i > -1)
         {
            node = xmlList[i];
            startTime = Number(ModelUtilities.timeStringToNumber(String(node.@startTime)));
            endTime = Number(ModelUtilities.timeStringToNumber(String(node.@closeTime)));
            if(nowTime > startTime && nowTime < endTime)
            {
               break;
            }
            i--;
         }
         durationID = String(node.@areaId).split(TextStyle.CHAR_COMMA);
         eventStartTime = String(xmlList.(@id == durationID[0])[0].@startTime);
         eventEndTime = String(xmlList.(@id == durationID[1])[0].@closeTime);
         startTimeArray = ModelUtilities.timeStringToArray(eventStartTime);
         closeTimeArray = ModelUtilities.timeStringToArray(eventEndTime);
         this._dataVO.eventTime = StringUtil.substitute(GL.TIME,startTimeArray[0],startTimeArray[1],startTimeArray[2],startTimeArray[3]) + TextStyle.CHAR_HYPHEN + StringUtil.substitute(GL.TIME,closeTimeArray[0],closeTimeArray[1],closeTimeArray[2],closeTimeArray[3]);
         this._dataVO.eventEndTime = ModelUtilities.timeStringToNumber(eventEndTime);
         level = String(node.@level).split("|");
         levelGoods = String(node.@levelGoods).split(",");
         i = level.length - 1;
         while(i > -1)
         {
            if(buyLevel > level[i])
            {
               goods = String(levelGoods[i]).split("|");
               break;
            }
            i--;
         }
         goodsVOArray = [];
         i = goods.length - 1;
         while(i > -1)
         {
            goodVO = new GoodVO();
            goodVO.id = goods[i];
            goodsVOArray[i] = goodVO;
            i--;
         }
         this._dataVO.goods = Vector.<GoodVO>(goodsVOArray);
         xmlList = XmlManager.discount_goods.children();
         i = xmlList.length() - 1;
         while(i > -1)
         {
            node = xmlList[i];
            index = this._findGoodVOIndex(node.@id);
            if(index > -1)
            {
               goodVO = this._dataVO.goods[index];
               goodVO.id = node.@id;
               goodVO.IItem = ItemManager.getInstance().getItemTemplate(node.@itemId);
               discount = int(node.@discount) / 10000;
               goodVO.cost = node.@gold;
               goodVO.originalCost = String(int(int(goodVO.cost) / discount));
               goodVO.discount = String(100 - int(discount * 100));
               goodVO.limit = Boolean(int(node.@serverLimit));
               buyLimit = String(node.@buyLimit).split(TextStyle.CHAR_VERTICAL_BARS);
               if(MainData.getInstance().userData.vip < buyLimit.length)
               {
                  goodVO.canBuy = goodVO.buyLimit = buyLimit[MainData.getInstance().userData.vip];
               }
               duration = Number(node.@buyTime) * 1000;
               goodVO.endTime = startTime + duration;
               if(goodVO.endTime < nowTime)
               {
                  goodVO = null;
                  this._dataVO.goods.splice(index,1);
               }
            }
            i--;
         }
         this._dataVO.totalPages = Math.ceil(this._dataVO.goods.length / this._dataVO.singlePageShowMax);
      }
      
      public function delGoodVO(param1:int) : void
      {
         var _loc2_:int = this._findGoodVOIndex(param1);
         if(_loc2_ > -1)
         {
            this._dataVO.goods.splice(_loc2_,1);
            this._dataVO.totalPages = Math.ceil(this._dataVO.goods.length / this._dataVO.singlePageShowMax);
         }
      }
      
      private function _findGoodVOIndex(param1:int) : int
      {
         var _loc2_:* = int(this._dataVO.goods.length - 1);
         while(_loc2_ > -1)
         {
            if(this._dataVO.goods[_loc2_].id == param1)
            {
               return _loc2_;
            }
            _loc2_--;
         }
         return -1;
      }
      
      public function initDataReady(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         this._xmlConfig(param1.level);
         if(param1.server)
         {
            for(_loc2_ in param1.server)
            {
               _loc3_ = this._findGoodVOIndex(int(_loc2_));
               if(_loc3_ > -1)
               {
                  this._dataVO.goods[_loc3_].remainder = param1.server[_loc2_];
                  this._updateCanBuy(_loc3_);
               }
            }
         }
         if(param1.user)
         {
            for(_loc2_ in param1.user)
            {
               _loc3_ = this._findGoodVOIndex(int(_loc2_));
               if(_loc3_ > -1)
               {
                  this._dataVO.goods[_loc3_].purchased = param1.user[_loc2_];
                  this._updateCanBuy(_loc3_);
               }
            }
         }
         sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY);
      }
      
      public function updateUserData(param1:Object, param2:int, param3:int, param4:Number) : void
      {
         var _loc6_:* = undefined;
         var _loc7_:Item = null;
         var _loc5_:int = this._findGoodVOIndex(param2);
         if(_loc5_ > -1)
         {
            this._dataVO.goods[_loc5_].purchased += param3;
            this._updateCanBuy(_loc5_);
            sendNotification(NoticeConst.DISCOUNT_PROMOTIONS_UPDATE,this._dataVO.goods[_loc5_]);
         }
         for(_loc6_ in param1)
         {
            _loc7_ = ItemFactory.creatItem(param1[_loc6_]);
            MainData.getInstance().bagData.setGridItem(_loc6_,_loc7_);
         }
      }
      
      public function updateGoods(param1:int, param2:int) : void
      {
         var _loc3_:int = this._findGoodVOIndex(param1);
         if(_loc3_ > -1)
         {
            this._dataVO.goods[_loc3_].remainder -= param2;
            this._updateCanBuy(_loc3_);
            sendNotification(NoticeConst.DISCOUNT_PROMOTIONS_UPDATE,this._dataVO.goods[_loc3_]);
         }
      }
      
      private function _updateCanBuy(param1:int) : void
      {
         var _loc2_:GoodVO = this._dataVO.goods[param1];
         var _loc3_:int = _loc2_.buyLimit - _loc2_.purchased;
         if(_loc2_.limit && _loc3_ > _loc2_.remainder)
         {
            _loc3_ = _loc2_.remainder;
         }
         _loc2_.canBuy = _loc3_;
      }
      
      public function openSendCompCheck(param1:GoodVO) : String
      {
         var _loc2_:String = null;
         if(param1.canBuy < 1)
         {
            _loc2_ = GL.OVER;
         }
         else if(param1.limit && param1.remainder == 0)
         {
            _loc2_ = GL.GOOD_NOT_ENOUGH;
         }
         return _loc2_;
      }
      
      public function sendCompConfirmCheck(param1:GoodVO, param2:int, param3:Number) : String
      {
         var _loc4_:String = null;
         if(ModelUtilities.bagFull(param1.IItem,param2))
         {
            _loc4_ = GL.BAG_NOT_ENOUGH;
         }
         else if(param1.purchased + param2 > param1.buyLimit)
         {
            _loc4_ = GL.OVER;
         }
         else if(param1.limit && param2 > param1.remainder)
         {
            _loc4_ = GL.GOOD_NOT_ENOUGH;
         }
         else if(param3 > int(MainData.getInstance().bagData.userBag.numItems(700083)))
         {
            _loc4_ = "物品不足，无法购买";
         }
         return _loc4_;
      }
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}

