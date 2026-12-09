package prize.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.copy.CopyManager;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import prize.dataManager.BoxPrizeData;
   import prize.dataManager.PrizeInfoData;
   import prize.dataManager.PrizeManage;
   import util.Globalization;
   
   public class PrizeProxy extends Proxy
   {
      
      public static const NAME:String = "prize.proxy.PrizeProxy";
      
      private var _canEnterCopyIds:Array;
      
      private var _copyInfoMap:Object = {};
      
      public function PrizeProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function getCopyInfoMap() : Object
      {
         return this._copyInfoMap;
      }
      
      public function clearCopyInfoMap() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this._copyInfoMap)
         {
            delete this._copyInfoMap[_loc1_];
         }
      }
      
      public function getCanEnterCopyIds() : Array
      {
         return this._canEnterCopyIds;
      }
      
      public function getCopyStarNum(param1:int) : int
      {
         return this._copyInfoMap[param1].starNum;
      }
      
      public function prizeIsGet(param1:int, param2:int) : Boolean
      {
         var _loc3_:int = int(this._copyInfoMap[param2].prizeNum);
         return !(_loc3_ >> param1 & 1);
      }
      
      public function getCopyProcess(param1:int) : Number
      {
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:Number = NaN;
         var _loc2_:int = int(CopyManager.getNormalArmies(param1).length);
         var _loc3_:Object = this._copyInfoMap[param1].defeatArmyInfo;
         var _loc4_:Array = [];
         for(_loc5_ in _loc3_)
         {
            if(int(_loc5_) < 100001 || int(_loc5_) > 200000)
            {
               _loc4_.push(int(_loc5_));
            }
         }
         _loc6_ = int(_loc4_.length);
         _loc7_ = _loc6_ / _loc2_ * 100;
         if(_loc7_ > 100)
         {
            _loc7_ = 100;
         }
         return _loc7_;
      }
      
      public function getAppraisalData(param1:int, param2:Array) : Array
      {
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:int = 0;
         var _loc3_:Array = [];
         var _loc4_:Object = this._copyInfoMap[param1].appraisalInfo;
         for each(_loc5_ in param2)
         {
            _loc6_ = {};
            _loc6_.armyId = _loc5_;
            _loc7_ = int(_loc4_[_loc5_]);
            if(_loc7_ == 0)
            {
               _loc6_.appraisal = 10;
            }
            else
            {
               _loc6_.appraisal = _loc7_;
            }
            _loc3_.push(_loc6_);
         }
         return _loc3_;
      }
      
      public function getArmyDefeatNums(param1:int, param2:Array) : Array
      {
         var _loc5_:int = 0;
         var _loc6_:uint = 0;
         var _loc3_:Array = [];
         var _loc4_:Object = this._copyInfoMap[param1].defeatArmyInfo;
         for each(_loc5_ in param2)
         {
            _loc6_ = uint(_loc4_[_loc5_]);
            _loc3_.push(_loc6_);
         }
         return _loc3_;
      }
      
      public function getSpecialPrizeIds(param1:int) : Array
      {
         var _loc4_:String = null;
         var _loc2_:Array = [];
         var _loc3_:Object = this._copyInfoMap[param1].specialPrizeInfo;
         for(_loc4_ in _loc3_)
         {
            _loc2_.push(_loc4_);
         }
         return _loc2_;
      }
      
      public function changePrizeGetInfo(param1:int, param2:int) : void
      {
         if(this.prizeIsGet(param1,param2))
         {
            this._copyInfoMap[param2].prizeNum += 1 << param1;
         }
      }
      
      public function handleCMD(param1:String, param2:*) : void
      {
         var _loc3_:Object = param2;
         switch(param1)
         {
            case NoticeConst.CS_ENTER_COPY_PRIZE:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_GETALLCOPIESID,this.onEnterCopyPrize);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_GETALLCOPIESID,new SocketCallback(NetConst.RE_COPY_GETALLCOPIESID));
               break;
            case NoticeConst.CS_CURRENT_COPY_PRIZE:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_GETCOPYINFO,this.onGetCopyInfo);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_GETCOPYINFO,new SocketCallback(NetConst.RE_COPY_GETCOPYINFO,[_loc3_.copyId]),_loc3_.copyId);
               break;
            case NoticeConst.CS_GET_PRIZE:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_PRIZE,this.onGetPrize);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_PRIZE,new SocketCallback(NetConst.RE_GET_PRIZE,[_loc3_.boxId,_loc3_.copyId]),_loc3_.copyId,_loc3_.boxId);
         }
      }
      
      private function onEnterCopyPrize(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_GETALLCOPIESID,this.onEnterCopyPrize);
         if(param1.data != "err")
         {
            this._canEnterCopyIds = param1.data as Array;
            sendNotification(NoticeConst.SC_ENTER_COPY_PRIZE);
         }
      }
      
      private function onGetCopyInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:PrizeInfoData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_GETCOPYINFO,this.onGetCopyInfo);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = param1.data.copyInfo;
            _loc4_ = new PrizeInfoData();
            _loc4_.starNum = _loc3_.score;
            _loc4_.prizeNum = _loc3_.prized_num;
            _loc4_.defeatArmyInfo = _loc3_.va_copy_info.defeat_id_times;
            _loc4_.appraisalInfo = _loc3_.va_copy_info.id_appraisal;
            _loc4_.specialPrizeInfo = _loc3_.va_copy_info.prize_ids;
            this._copyInfoMap[_loc2_] = _loc4_;
            sendNotification(NoticeConst.SC_CURRENT_COPY_PRIZE);
         }
      }
      
      private function onGetPrize(param1:SocketDataEvent) : void
      {
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:int = 0;
         var _loc10_:Object = null;
         var _loc11_:* = undefined;
         var _loc12_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_PRIZE,this.onGetPrize);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         var _loc4_:BoxPrizeData = PrizeManage.instance.getBoxPrizeInfo(_loc2_,_loc3_);
         var _loc5_:String = "";
         var _loc6_:String = Globalization.getString("copyPrize.3");
         if(param1.data != "err")
         {
            if(_loc4_.belly != 0)
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc4_.belly;
               _loc6_ += _loc4_.belly + Globalization.getString("copyPrize.4") + "\n";
            }
            if(_loc4_.exp != 0)
            {
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + _loc4_.exp;
               _loc6_ += _loc4_.exp + Globalization.getString("copyPrize.5") + "\n";
            }
            if(_loc4_.renown != 0)
            {
               MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + _loc4_.renown;
               _loc6_ += _loc4_.renown + Globalization.getString("copyPrize.6") + "\n";
            }
            if(_loc4_.gold != 0)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + _loc4_.gold;
               _loc6_ += "<font color=\'#faf945\'>" + _loc4_.gold + "</font>" + Globalization.getString("copyPrize.7") + "\n";
            }
            if(_loc4_.itemId.length != 0)
            {
               for each(_loc7_ in _loc4_.itemId)
               {
                  _loc8_ = _loc7_.split("|")[0];
                  _loc9_ = int(_loc7_.split("|")[1]);
                  _loc6_ += MessageReceive.getItemColorName(int(_loc8_)) + "*" + _loc9_;
               }
            }
            if(_loc4_.itemId.length != 0 && param1.data != null)
            {
               _loc10_ = param1.data;
               for(_loc11_ in _loc10_)
               {
                  _loc12_ = ItemFactory.creatItem(_loc10_[_loc11_]);
                  MainData.getInstance().bagData.setGridItem(_loc11_,_loc12_);
               }
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc6_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            this.changePrizeGetInfo(_loc2_,_loc3_);
            sendNotification(NoticeConst.SC_GET_PRIZE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copyPrize.2"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
   }
}

