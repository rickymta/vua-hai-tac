package equipment.proxy
{
   import equipment.data.SmeltData;
   import equipment.data.SmeltManager;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.exchange.IntegralExchangeManager;
   import game.xmlParsers.user.VIPManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class EquipmentProxy extends Proxy
   {
      
      public static const NAME:String = "EquipmentProxy";
      
      private var _artisonStaticData:Array = [];
      
      private var _getRingItemName:String = "";
      
      private var _getMagicItemName:String = "";
      
      private var _getRingItemInfo:Array = [];
      
      private var _getMagicItemInfo:Array = [];
      
      private var _ringPrevQuality:int = 0;
      
      private var _magicPrevQuality:int = 0;
      
      private var time:Timer;
      
      private var _ringSmeltData:SmeltData = new SmeltData();
      
      private var _magicSmeltData:SmeltData = new SmeltData();
      
      private var _smeltCommonData:SmeltData = new SmeltData();
      
      public function EquipmentProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function get level() : int
      {
         return MainData.getInstance().groupData.roleModle.level;
      }
      
      public function getOpenArtisonInfo() : Array
      {
         var _loc1_:int = int(MainData.getInstance().userData.vip);
         return VIPManager.instance.getVIPDataByVIP(_loc1_).openArtisonInfo();
      }
      
      public function getArtisonById(param1:int) : Object
      {
         var _loc4_:Object = null;
         var _loc2_:Array = SmeltManager.smeltArtisanInfoArr;
         var _loc3_:Object = new Object();
         for each(_loc4_ in _loc2_)
         {
            if(_loc4_.id == param1)
            {
               _loc3_.id = param1;
               _loc3_.lv = _loc4_.staticLevel;
               _loc3_.type = _loc4_.type;
               _loc3_.name = _loc4_.name;
               return _loc3_;
            }
         }
         return null;
      }
      
      public function get clearCdTimeGold() : int
      {
         var _loc1_:XMLList = XmlManager.smeltConf.smelting;
         var _loc2_:int = int(_loc1_.@clearCdPerGold);
         var _loc3_:int = Math.ceil((data.cd_time - TimeManager.getInstance().getTime() / 1000) / 60);
         return _loc3_ * _loc2_;
      }
      
      public function get surplusSmeltNum() : int
      {
         return data.last_smelt_times;
      }
      
      public function get surGoldOpenArtisonNum() : int
      {
         return int(this.getOpenArtisonInfo()[0] - data.gold_artificer_times);
      }
      
      public function get ringQuality() : int
      {
         return data.quality_1;
      }
      
      public function get magicQuality() : int
      {
         return data.quality_2;
      }
      
      public function setRingSmeltData() : void
      {
         this._ringSmeltData.getEquipmentName = this._getRingItemName;
         this._ringSmeltData.smeltQuality = this.ringQuality;
         this._ringSmeltData.smeltTimes = data.smelt_times_1;
         this._ringSmeltData.productItem = this._getRingItemInfo;
      }
      
      public function get ringSmeltData() : SmeltData
      {
         return this._ringSmeltData;
      }
      
      public function setMagicSmeltData() : void
      {
         this._magicSmeltData.getEquipmentName = this._getMagicItemName;
         this._magicSmeltData.smeltQuality = this.magicQuality;
         this._magicSmeltData.smeltTimes = data.smelt_times_2;
         this._magicSmeltData.productItem = this._getMagicItemInfo;
      }
      
      public function get magicSmeltData() : SmeltData
      {
         return this._magicSmeltData;
      }
      
      public function setSmeltCommonData() : void
      {
         this._smeltCommonData.smeltTimesSum = SmeltManager.getSmeltNum(this.level);
         this._smeltCommonData.surplusSmeltTimes = this.surplusSmeltNum;
         this._smeltCommonData.artisonLeaveTime = int(data.artificer_leave_time - TimeManager.getInstance().getTime() / 1000);
         this._smeltCommonData.openArtisonNumMax = this.getOpenArtisonInfo()[0];
         this._smeltCommonData.openArtisonNum = data.gold_artificer_times;
         this._smeltCommonData.smeltCDTime = this.cdTime;
         MainData.getInstance().exitTipsData.smeltCount = this.surplusSmeltNum;
      }
      
      public function get smeltCommonData() : SmeltData
      {
         return this._smeltCommonData;
      }
      
      public function get artisanOpenInfo() : Array
      {
         return data.va_smelt_info.artificers as Array;
      }
      
      public function get redIntegral() : int
      {
         return data.va_smelt_info.integral.red;
      }
      
      public function get purpleIntegral() : int
      {
         return data.va_smelt_info.integral.purple;
      }
      
      public function get cdTime() : int
      {
         return data.cd_time - TimeManager.getInstance().getTime() / 1000;
      }
      
      public function get ringPrevQuality() : int
      {
         return this._ringPrevQuality;
      }
      
      public function get magicPrevQuality() : int
      {
         return this._magicPrevQuality;
      }
      
      public function initPrecQuality() : void
      {
         this._ringPrevQuality = data.quality_1;
         this._magicPrevQuality = data.quality_2;
      }
      
      public function changeSmeltInfo(param1:Object, param2:int) : void
      {
         if(param2 == 1)
         {
            this._getRingItemName = "";
            this._ringPrevQuality = data.quality_1;
            data.quality_1 += param1.quality_1;
            ++data.smelt_times_1;
            this.setRingSmeltData();
         }
         else if(param2 == 2)
         {
            this._getMagicItemName = "";
            this._magicPrevQuality = data.quality_2;
            data.quality_2 += param1.quality_2;
            ++data.smelt_times_2;
            this.setMagicSmeltData();
         }
         data.last_smelt_times += param1.isLucky - 1;
         this.refreshOpenArtisan(param1.artID);
         this.setSmeltCommonData();
      }
      
      private function refreshOpenArtisan(param1:int) : void
      {
         var _loc3_:Object = null;
         var _loc2_:Array = data.va_smelt_info.artificers as Array;
         if(param1 != 0)
         {
            for each(_loc3_ in _loc2_)
            {
               if(_loc3_.type == this.getArtisonById(param1).type)
               {
                  _loc3_ = this.getArtisonById(param1);
                  break;
               }
            }
            _loc2_.push(this.getArtisonById(param1));
         }
         data.va_smelt_info.artificers = _loc2_;
         this.setSmeltCommonData();
      }
      
      public function changeGetInfo(param1:Object, param2:int, param3:String, param4:Array) : void
      {
         if(param2 == 1)
         {
            this._getRingItemInfo = [];
            data.quality_1 = 0;
            data.smelt_times_1 = 0;
            this._getRingItemName = param3;
            this._getRingItemInfo = param4;
            this.setRingSmeltData();
         }
         else if(param2 == 2)
         {
            this._getMagicItemInfo = [];
            data.quality_2 = 0;
            data.smelt_times_2 = 0;
            this._getMagicItemName = param3;
            this._getMagicItemInfo = param4;
            this.setMagicSmeltData();
         }
         data.va_smelt_info.integral.red = param1.integral.red;
         data.va_smelt_info.integral.purple = param1.integral.purple;
         data.cd_time = param1.cd_time;
         this.setSmeltCommonData();
      }
      
      public function changeCdTime() : void
      {
         data.cd_time = TimeManager.getInstance().getTime() / 1000;
         this.setSmeltCommonData();
      }
      
      public function changeArtison(param1:int) : void
      {
         if(param1 != 0)
         {
            this.refreshOpenArtisan(param1);
         }
         ++data.gold_artificer_times;
         this.setSmeltCommonData();
      }
      
      public function refreshArtison() : void
      {
         data.va_smelt_info.artificers = [];
         data.artificer_leave_time = int(TimeManager.getInstance().getTime() / 1000) + 72 * 60 * 60;
         this.setSmeltCommonData();
      }
      
      public function handlerCommand(param1:String, param2:Object) : void
      {
         var _loc3_:Array = param2 as Array;
         switch(param1)
         {
            case NoticeConst.CS_ENTER_EQUIPMENT_PRODUCT:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_ENTER_EQUIPMENT_PRODUCT,this.onEnterSmelt);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ENTER_EQUIPMENT_PRODUCT,new SocketCallback(NetConst.RE_ENTER_EQUIPMENT_PRODUCT,["enter"]));
               break;
            case NoticeConst.CS_LEVEL_CHANGE_PRODUCT:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_ENTER_EQUIPMENT_PRODUCT,this.onEnterSmelt);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ENTER_EQUIPMENT_PRODUCT,new SocketCallback(NetConst.RE_ENTER_EQUIPMENT_PRODUCT,["change"]));
               break;
            case NoticeConst.CS_START_SMELT:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_START_SMELT,this.onStartSmelt);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_START_SMELT,new SocketCallback(NetConst.RE_START_SMELT,[_loc3_[0],_loc3_[1],_loc3_[2]]),_loc3_[0],_loc3_[1]);
               break;
            case NoticeConst.CS_START_PRODUCT:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_START_PRODUCT,this.onProduct);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_START_PRODUCT,new SocketCallback(NetConst.RE_START_PRODUCT,[_loc3_[0]]),_loc3_[0]);
               break;
            case NoticeConst.CS_CLEAR_CDTIME:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_CLEAR_CDTIME,this.onClearCdTime);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CLEAR_CDTIME,new SocketCallback(NetConst.RE_CLEAR_CDTIME));
               break;
            case NoticeConst.CS_OPEN_ARTISON:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_OPEN_ARTISON,this.onOpenArtison);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OPEN_ARTISON,new SocketCallback(NetConst.RE_OPEN_ARTISON));
               break;
            case NoticeConst.CS_REFRESH_ARTISON:
               this.onRefreshArtison();
               break;
            case NoticeConst.CS_EXCHANGE_RING_AND_MAGIC:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_RING_AND_MAGIC,this.onExchangeItem);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_RING_AND_MAGIC,new SocketCallback(NetConst.RE_EXCHANGE_RING_AND_MAGIC,[_loc3_[0],_loc3_[1],_loc3_[2]]),_loc3_[0],_loc3_[2]);
               break;
            case NoticeConst.CS_QUICK_SMELT:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_QUICK_SMELT_BACK,this.onQuickSmelt);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_QUICK_SMELT,new SocketCallback(NetConst.RE_QUICK_SMELT_BACK,[_loc3_[0],_loc3_[1],_loc3_[2],_loc3_[3],_loc3_[4],_loc3_[5],_loc3_[6],_loc3_[7],_loc3_[8]]),_loc3_[0],_loc3_[1]);
         }
      }
      
      private function onEnterSmelt(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:Date = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ENTER_EQUIPMENT_PRODUCT,this.onEnterSmelt);
         var _loc2_:String = param1.callbackParames[0];
         for(_loc3_ in param1.data)
         {
            if(_loc3_ == "artificer_leave_time" || _loc3_ == "cd_time")
            {
               _loc4_ = TimeManager.setTimezoneOffset(param1.data[_loc3_] * 1000);
               param1.data[_loc3_] = _loc4_.time / 1000;
            }
         }
         setData(param1.data);
         this.setRingSmeltData();
         this.setMagicSmeltData();
         this.setSmeltCommonData();
         this.initPrecQuality();
         if(_loc2_ == "enter")
         {
            sendNotification(NoticeConst.SC_ENTER_EQUIPMENT_PRODUCT);
         }
         else
         {
            sendNotification(NoticeConst.SC_LEVEL_CHANGE_PRODUCT);
         }
      }
      
      private function onStartSmelt(param1:SocketDataEvent) : void
      {
         var _loc9_:String = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:String = null;
         var _loc20_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_START_SMELT,this.onStartSmelt);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         var _loc4_:Point = (param1.callbackParames as Array)[2];
         var _loc5_:String = "";
         var _loc6_:String = "\'#ecff1e\'";
         if(param1.data != "err")
         {
            if(_loc2_ == 0)
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - SmeltManager.getSmeltBelly(this.level);
            }
            else
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - SmeltManager.getSmeltNeedGold(_loc2_);
            }
            this.changeSmeltInfo(param1.data,_loc3_);
            _loc12_ = 0;
            if(_loc3_ == 1)
            {
               _loc12_ = int(param1.data.quality_1);
            }
            else if(_loc3_ == 2)
            {
               _loc12_ = int(param1.data.quality_2);
            }
            _loc13_ = int(param1.data.artID);
            _loc14_ = int(param1.data.isLucky);
            _loc15_ = int(param1.data.isCritical);
            _loc16_ = 1;
            if(_loc13_ != 0)
            {
               _loc17_ = int(this.getArtisonById(_loc13_).type);
               _loc18_ = int(this.getArtisonById(_loc13_).lv);
               _loc19_ = this.getArtisonById(_loc13_).name;
               _loc20_ = SmeltManager.getArtisanColor(_loc18_);
            }
            if(_loc13_ != 0 && _loc14_ == 0 && _loc15_ == 0)
            {
               _loc16_ = 2;
            }
            else if(_loc13_ == 0 && _loc14_ == 0 && _loc15_ != 0)
            {
               _loc16_ = 3;
            }
            else if(_loc13_ != 0 && _loc14_ == 0 && _loc15_ != 0)
            {
               _loc16_ = 4;
            }
            else if(_loc13_ == 0 && _loc14_ != 0 && _loc15_ == 0)
            {
               _loc16_ = 5;
            }
            else if(_loc13_ != 0 && _loc14_ != 0 && _loc15_ == 0)
            {
               _loc16_ = 6;
            }
            else if(_loc13_ == 0 && _loc14_ != 0 && _loc15_ != 0)
            {
               _loc16_ = 7;
            }
            else if(_loc13_ != 0 && _loc14_ != 0 && _loc15_ != 0)
            {
               _loc16_ = 8;
            }
            switch(_loc16_)
            {
               case 1:
                  _loc5_ = StringUtil.substitute(Globalization.rongliantishi1,_loc12_,_loc6_);
                  break;
               case 2:
                  _loc5_ = StringUtil.substitute(Globalization.rongliantishi2,_loc12_,_loc20_,_loc18_,_loc19_,_loc6_);
                  break;
               case 3:
                  _loc5_ = StringUtil.substitute(Globalization.rongliantishi3,_loc12_,_loc6_,_loc6_);
                  break;
               case 4:
                  _loc5_ = StringUtil.substitute(Globalization.rongliantishi4,_loc12_,_loc20_,_loc18_,_loc19_,_loc6_,_loc6_);
                  break;
               case 5:
                  _loc5_ = StringUtil.substitute(Globalization.rongliantishi5,_loc12_,_loc6_,_loc6_);
                  break;
               case 6:
                  _loc5_ = StringUtil.substitute(Globalization.rongliantishi6,_loc12_,_loc20_,_loc18_,_loc19_,_loc6_,_loc6_);
                  break;
               case 7:
                  _loc5_ = StringUtil.substitute(Globalization.rongliantishi7,_loc12_,_loc6_,_loc6_,_loc6_);
                  break;
               case 8:
                  _loc5_ = StringUtil.substitute(Globalization.rongliantishi8,_loc12_,_loc20_,_loc18_,_loc19_,_loc6_,_loc6_,_loc6_);
            }
            sendNotification(NoticeConst.SC_SMELT,[_loc3_,_loc17_]);
         }
         else if(_loc2_ == 0)
         {
            _loc5_ = Globalization.ronglianbeilibuzu;
         }
         else
         {
            _loc5_ = Globalization.ronglianjinbibuzu;
         }
         var _loc7_:Array = _loc5_.match(/\<.+?\>/g);
         var _loc8_:String = _loc5_;
         for each(_loc9_ in _loc7_)
         {
            _loc8_ = _loc8_.replace(_loc9_,"");
         }
         _loc10_ = _loc8_.length * 14;
         _loc11_ = int((_loc10_ - 44) / 2);
         _loc4_.x -= _loc11_;
         _loc5_.replace(_loc7_[0],"");
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc5_,
            "textFormat":TextFormatLib.format_0x00FF00_14px,
            "point":_loc4_
         });
      }
      
      private function onProduct(param1:SocketDataEvent) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc11_:Item = null;
         var _loc12_:Date = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_START_PRODUCT,this.onProduct);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:Object = param1.data;
         var _loc4_:Array = [];
         if(_loc3_ != "err")
         {
            for(_loc5_ in _loc3_.itemInfo.bag)
            {
               _loc11_ = ItemFactory.creatItem(_loc3_.itemInfo.bag[_loc5_]);
               MainData.getInstance().bagData.getBagByGridIndex(_loc5_).addGrid(_loc5_,_loc11_);
               _loc4_.push(_loc11_);
            }
            _loc6_ = 0;
            if(_loc2_ == 1)
            {
               _loc6_ = this.ringQuality;
            }
            else if(_loc2_ == 2)
            {
               _loc6_ = this.magicQuality;
            }
            _loc7_ = _loc3_.itemInfo.item.item_template_id;
            _loc8_ = ItemManager.getInstance().getItemTemplate(_loc7_).name;
            if(_loc3_.hasOwnProperty("cd_time"))
            {
               _loc12_ = TimeManager.setTimezoneOffset(_loc3_.cd_time * 1000);
               _loc3_.cd_time = _loc12_.time / 1000;
            }
            this.changeGetInfo(_loc3_,_loc2_,_loc8_,_loc4_);
            _loc9_ = int(ItemManager.getInstance().getItemTemplate(_loc7_).quality);
            _loc10_ = SmeltManager.getItemColor(_loc9_);
            sendNotification(NoticeConst.SC_START_PRODUCT,[Globalization.ronglianhuodewupin,_loc6_,_loc8_,_loc2_,_loc10_]);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.beibaoyiman,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function onQuickSmelt(param1:SocketDataEvent) : void
      {
         var smeltType:int;
         var point:Point;
         var needBelly:int;
         var needGold:int;
         var luckGold:int;
         var smeltNum:int;
         var popText:String;
         var importantTextColor:String;
         var luckyTime:int;
         var leftLuckyTime:int;
         var smeltAllNum:int;
         var obj:Object = null;
         var smeltPos:int = 0;
         var ringNum:int = 0;
         var magicNum:int = 0;
         var leftSmeltingNum:int = 0;
         var key:* = undefined;
         var qlyArr:Array = null;
         var keyArr:Array = null;
         var i:int = 0;
         var totalQuality:int = 0;
         var itemTemId:String = null;
         var itemName:String = null;
         var itemQuality:int = 0;
         var itemColor:String = null;
         var getArtIds:Array = null;
         var popTxt:String = null;
         var txtColor:String = null;
         var idx:int = 0;
         var leftNum:int = 0;
         var onceNeedBelly:int = 0;
         var userBelly:Number = NaN;
         var canBellySmeltNum:int = 0;
         var userGold:Number = NaN;
         var canGoldSmeltNum:int = 0;
         var costGold:int = 0;
         var index:* = undefined;
         var itemBag:Item = null;
         var item:Item = null;
         var n:int = 0;
         var artId:int = 0;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_QUICK_SMELT_BACK,this.onQuickSmelt);
         obj = e.data;
         if(e.error != "ok")
         {
            return;
         }
         smeltType = int((e.callbackParames as Array)[0]);
         smeltPos = int((e.callbackParames as Array)[1]);
         point = (e.callbackParames as Array)[2];
         needBelly = int((e.callbackParames as Array)[3]);
         needGold = int((e.callbackParames as Array)[4]);
         luckGold = int((e.callbackParames as Array)[5]);
         smeltNum = int((e.callbackParames as Array)[6]);
         ringNum = int((e.callbackParames as Array)[7]);
         magicNum = int((e.callbackParames as Array)[8]);
         popText = "";
         importantTextColor = "\'#ecff1e\'";
         luckyTime = int(obj.luckyTimes);
         leftLuckyTime = 0;
         smeltAllNum = luckyTime + smeltNum;
         leftSmeltingNum = 0;
         if(obj != "err")
         {
            if(smeltType == 0)
            {
               if(luckyTime != 0)
               {
                  onceNeedBelly = SmeltManager.getSmeltBelly(MainData.getInstance().groupData.roleModle.level);
                  userBelly = Number(MainData.getInstance().userData.belly_num);
                  canBellySmeltNum = userBelly / onceNeedBelly;
                  if(smeltAllNum > canBellySmeltNum)
                  {
                     needBelly = canBellySmeltNum * onceNeedBelly;
                     leftLuckyTime = smeltAllNum - canBellySmeltNum;
                     leftSmeltingNum = canBellySmeltNum;
                  }
                  else if(canBellySmeltNum > smeltAllNum)
                  {
                     needBelly = smeltAllNum * onceNeedBelly;
                     leftLuckyTime = 0;
                     leftSmeltingNum = smeltAllNum;
                  }
                  else
                  {
                     needBelly = smeltAllNum * onceNeedBelly;
                     leftLuckyTime = 0;
                     leftSmeltingNum = smeltAllNum;
                  }
               }
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - needBelly;
            }
            else
            {
               if(luckyTime != 0)
               {
                  userGold = Number(MainData.getInstance().userData.gold_num);
                  canGoldSmeltNum = userGold / luckGold;
                  if(smeltAllNum > canGoldSmeltNum)
                  {
                     needGold = canGoldSmeltNum * luckGold;
                     leftLuckyTime = smeltAllNum - canGoldSmeltNum;
                     leftSmeltingNum = canGoldSmeltNum;
                  }
                  else if(canGoldSmeltNum > smeltAllNum)
                  {
                     needGold = smeltAllNum * luckGold;
                     leftLuckyTime = 0;
                     leftSmeltingNum = smeltAllNum;
                  }
                  else
                  {
                     needGold = smeltAllNum * luckGold;
                     leftLuckyTime = 0;
                     leftSmeltingNum = smeltAllNum;
                  }
               }
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - needGold;
            }
            for(key in obj.itemInfo.bag)
            {
               for(index in obj.itemInfo.bag[key])
               {
                  itemBag = ItemFactory.creatItem(obj.itemInfo.bag[key][index]);
                  MainData.getInstance().bagData.getBagByGridIndex(index).addGrid(index,itemBag);
               }
            }
            qlyArr = [];
            keyArr = [];
            for(key in obj.itemInfo.item)
            {
               keyArr.push(key);
            }
            keyArr.sort();
            i = 0;
            while(i < keyArr.length)
            {
               item = ItemFactory.creatItem(obj.itemInfo.item[keyArr[i]],false,false);
               qlyArr.push(item);
               i++;
            }
            totalQuality = 0;
            getArtIds = e.data.artIDs;
            if(smeltPos == 1)
            {
               totalQuality = int(obj.quality_1);
            }
            else
            {
               totalQuality = int(obj.quality_2);
            }
            if(getArtIds.length != 0)
            {
               n = 0;
               while(n < getArtIds.length)
               {
                  artId = int(getArtIds[n]);
                  this.refreshOpenArtisan(artId);
                  sendNotification(NoticeConst.SC_OPEN_ARTISON,[this.getArtisonById(artId).type]);
                  n++;
               }
            }
            this.time = new Timer(2500);
            popTxt = "";
            txtColor = "\'#ecff1e\'";
            popTxt = StringUtil.substitute(Globalization.getString("equipment.70"),txtColor,luckyTime);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":popTxt,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            MainData.getInstance().exitTipsData.smeltCount = data.last_smelt_times;
            data.last_smelt_times = leftLuckyTime;
            this.time.start();
            idx = 0;
            leftNum = 0;
            this.time.addEventListener(TimerEvent.TIMER,function():void
            {
               if(qlyArr.length == idx)
               {
                  time.stop();
                  if(totalQuality != 0)
                  {
                     if(smeltPos == 1)
                     {
                        leftNum = (leftSmeltingNum + ringNum) % 10;
                     }
                     else
                     {
                        leftNum = (leftSmeltingNum + magicNum) % 10;
                     }
                     sendNotification(NoticeConst.SC_LAST_NUM_REFRESH,[smeltPos,totalQuality,leftNum]);
                     sendNotification(NoticeConst.SC_QUICK_BURST,[totalQuality,smeltPos]);
                  }
                  return;
               }
               var _loc1_:Item = qlyArr[idx];
               var _loc3_:int = int(idx + 1);
               idx = _loc3_;
               itemTemId = _loc1_.data.item_template_id;
               itemName = ItemManager.getInstance().getItemTemplate(itemTemId).name;
               changeGetInfo(obj,smeltPos,itemName,qlyArr);
               itemQuality = ItemManager.getInstance().getItemTemplate(itemTemId).quality;
               itemColor = SmeltManager.getItemColor(itemQuality);
               sendNotification(NoticeConst.SC_QUICK_SEMLT,["",itemQuality,itemName,smeltPos,itemColor,idx - 1,_loc1_.data.quality]);
               sendNotification(NoticeConst.SC_QUICK_BURST,[_loc1_.data.quality,smeltPos]);
            });
            this.time.dispatchEvent(new TimerEvent(TimerEvent.TIMER));
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.beibaoyiman,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function stopTime() : void
      {
         if(this.time != null)
         {
            this.time.stop();
         }
      }
      
      private function onClearCdTime(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CLEAR_CDTIME,this.onClearCdTime);
         if(param1.data != "err")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data);
            this.changeCdTime();
            sendNotification(NoticeConst.SC_CLEAR_CDTIME);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.xiaochujinbibuzu,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function onRefreshArtison() : void
      {
         this.refreshArtison();
         sendNotification(NoticeConst.SC_REFRESH_ARTISON);
      }
      
      private function onOpenArtison(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OPEN_ARTISON,this.onOpenArtison);
         var _loc2_:int = param1.data as int;
         if(param1.data == "err")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.kaiqijinbibuzu,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(_loc2_ == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.gongjiangqubukaiqi,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - this.getOpenArtisonInfo()[1];
         var _loc3_:String = SmeltManager.getArtisanColor(this.getArtisonById(_loc2_).lv);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.kaiqigongjiangchenggong,_loc3_,this.getArtisonById(_loc2_).lv,this.getArtisonById(_loc2_).name),
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
         this.changeArtison(_loc2_);
         sendNotification(NoticeConst.SC_OPEN_ARTISON,[this.getArtisonById(_loc2_).type]);
      }
      
      private function onExchangeItem(param1:SocketDataEvent) : void
      {
         var _loc7_:Object = null;
         var _loc8_:* = undefined;
         var _loc9_:IBasicInterface = null;
         var _loc10_:String = null;
         var _loc11_:uint = 0;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc14_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_RING_AND_MAGIC,this.onExchangeItem);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:Point = param1.callbackParames[1];
         var _loc4_:int = int(param1.callbackParames[2]);
         var _loc5_:Point = new Point(Core.stgW - 135,4);
         var _loc6_:int = int(IntegralExchangeManager.instance.getCostScoreByTempID(_loc2_,"smelt")[1]);
         if(param1.data != "err")
         {
            _loc7_ = param1.data.bag;
            for(_loc8_ in _loc7_)
            {
               _loc14_ = ItemFactory.creatItem(_loc7_[_loc8_]);
               MainData.getInstance().bagData.getBagByGridIndex(_loc8_).addGrid(_loc8_,_loc14_);
            }
            if(param1.data.type == 1)
            {
               data.va_smelt_info.integral.red -= _loc6_ * _loc4_;
            }
            else if(param1.data.type == 2)
            {
               data.va_smelt_info.integral.purple -= _loc6_ * _loc4_;
            }
            sendNotification(NoticeConst.ITEM_EFFECT_CHIP,{
               "itemInfo":[{
                  "tempId":_loc2_,
                  "point":_loc3_
               }],
               "bagPoint":_loc5_
            });
            sendNotification(NoticeConst.SC_EXCHANGE_RING_AND_MAGIC);
            _loc9_ = ItemManager.getInstance().getItemTemplate(_loc2_.toString());
            _loc10_ = _loc9_.name;
            _loc11_ = uint(ItemQualityInfo.getQualityColor(_loc9_.quality));
            _loc12_ = MessageReceive.parseColor(_loc11_);
            _loc13_ = Globalization.getString("equipmentExchange.8");
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(_loc13_,_loc4_,_loc10_,_loc12_),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.40"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
      }
   }
}

