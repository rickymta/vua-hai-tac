package allBlue.proxy
{
   import allBlue.util.AllBlueUtil;
   import flash.filters.GlowFilter;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class MaterialProxy extends Proxy
   {
      
      public static const NAME:String = "allBlue.proxy.MaterialProxy";
      
      private var _collectBellyNumArr:Array = [];
      
      private var _collectItemsArr:Array = [];
      
      private var _monsterArr:Array = [];
      
      public function MaterialProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ENTER_ALLBLUE,this.enterInfoBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COLLECT_ALLBLUE,this.collectBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ATKMONSTER_ALLBLUE,this.atkSeaMonsterBack);
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ENTER_ALLBLUE,this.enterInfoBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COLLECT_ALLBLUE,this.collectBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ATKMONSTER_ALLBLUE,this.atkSeaMonsterBack);
      }
      
      public function get goldSurCollectNum() : int
      {
         return data.goldTimes;
      }
      
      public function get monsterId() : int
      {
         return data.monster_id;
      }
      
      public function set monsterId(param1:int) : void
      {
         data.monster_id = param1;
      }
      
      public function get monsterArr() : Array
      {
         return this._monsterArr;
      }
      
      public function set monsterArr(param1:Array) : void
      {
         this._monsterArr = param1;
      }
      
      public function get surplusAliveTimes() : int
      {
         return data.aliveTimes;
      }
      
      private function setMaterialBellyNum() : void
      {
         var _loc2_:* = undefined;
         var _loc1_:Object = data.bellyTimes;
         for(_loc2_ in _loc1_)
         {
            this._collectBellyNumArr.push({
               "materialId":_loc2_,
               "surBellyNum":_loc1_[_loc2_]
            });
         }
      }
      
      private function updateCollectData(param1:int) : void
      {
         var _loc2_:Object = null;
         for each(_loc2_ in this._collectBellyNumArr)
         {
            if(_loc2_.materialId == param1)
            {
               --_loc2_.surBellyNum;
               break;
            }
         }
      }
      
      public function handlerNotice(param1:String, param2:Object) : void
      {
         switch(param1)
         {
            case NoticeConst.CS_ENTER_ALLBLUE:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ENTER_ALLBLUE,new SocketCallback(NetConst.RE_ENTER_ALLBLUE));
               break;
            case NoticeConst.CS_COLLECT_ALLBLUE:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COLLECT_ALLBLUE,new SocketCallback(NetConst.RE_COLLECT_ALLBLUE,[param2.collectId,param2.collectType,param2.needMoney]),param2.collectId,param2.collectType,param2.collectGrade);
               break;
            case NoticeConst.CS_ATKMONSTER_ALLBLUE:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ATKMONSTER_ALLBLUE,new SocketCallback(NetConst.RE_ATKMONSTER_ALLBLUE),this.monsterId);
         }
      }
      
      private function enterInfoBack(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == "ok")
         {
            setData(param1.data);
            this.setMaterialBellyNum();
            this._monsterArr = data.monster_ary;
            sendNotification(AllBlueUtil.SC_HIT_MONSTERS,false);
            sendNotification(NoticeConst.SC_ENTER_ALLBLUE);
            sendNotification(AllBlueUtil.UPDATE_ALLBLUE_UPGRADE,{
               "level":param1.data.level,
               "point":param1.data.points
            });
         }
      }
      
      private function collectBack(param1:SocketDataEvent) : void
      {
         var _loc6_:Object = null;
         var _loc7_:* = undefined;
         var _loc8_:Item = null;
         var _loc9_:Object = null;
         var _loc10_:int = 0;
         var _loc11_:IBasicInterface = null;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc14_:uint = 0;
         var _loc15_:String = null;
         var _loc16_:GlowFilter = null;
         var _loc17_:Array = null;
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:Boolean = Boolean(param1.callbackParames[1]);
         var _loc4_:int = int(param1.callbackParames[2]);
         var _loc5_:String = param1.data.ret;
         switch(_loc5_)
         {
            case "ok":
               if(_loc3_)
               {
                  MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc4_;
                  this.updateCollectData(_loc2_);
               }
               else
               {
                  MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc4_;
                  this.updateCollectData(_loc2_);
               }
               _loc6_ = param1.data.res.bag;
               this._collectItemsArr.length = 0;
               for(_loc7_ in _loc6_)
               {
                  _loc8_ = ItemFactory.creatItem(_loc6_[_loc7_]);
                  MainData.getInstance().bagData.setGridItem(_loc7_,_loc8_);
               }
               this._collectItemsArr = param1.data.res.items;
               for each(_loc9_ in this._collectItemsArr)
               {
                  _loc10_ = int(_loc9_.item_num);
                  _loc11_ = ItemManager.getInstance().getItemTemplate(String(_loc9_.item_template_id));
                  _loc12_ = "bitmaps/" + _loc11_.smallSmallitem;
                  _loc13_ = _loc11_.name;
                  _loc14_ = uint(ItemQualityInfo.getQualityColor(_loc11_.quality));
                  _loc15_ = MessageReceive.parseColor(_loc14_);
                  _loc16_ = AllBlueUtil.getTextFilterByQuality(_loc11_.quality);
                  _loc17_ = [{
                     "iconUrl":_loc12_,
                     "text":StringUtil.substitute(Globalization.getString("AllBlue.3"),_loc10_,_loc13_,_loc15_),
                     "textFilter":_loc16_
                  }];
                  sendNotification(NoticeConst.POP_IMG_AND_TEXT_TIPS,{
                     "tipsInfo":_loc17_,
                     "textFormat":TextFormatLib.format_0xfcff00_18px
                  });
               }
               if(param1.data.res.monster_ary.length != 0)
               {
                  this._monsterArr = param1.data.res.monster_ary;
                  sendNotification(AllBlueUtil.SC_HIT_MONSTERS,true);
               }
               sendNotification(NoticeConst.SC_COLLECT_ALLBLUE,_loc2_);
               --MainData.getInstance().exitTipsData.allBlueCount;
               break;
            case "noTimes":
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AllBlue.4"),
                  "textFormat":TextFormatLib.format_0xFFFFFF_14px
               });
               break;
            case "noGold":
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AllBlue.5"),
                  "textFormat":TextFormatLib.format_0xFFFFFF_14px
               });
               break;
            case "noBelly":
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AllBlue.6"),
                  "textFormat":TextFormatLib.format_0xFFFFFF_14px
               });
               break;
            default:
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AllBlue.7"),
                  "textFormat":TextFormatLib.format_0xFFFFFF_14px
               });
         }
      }
      
      private function atkSeaMonsterBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:* = undefined;
         var _loc6_:Item = null;
         if(param1.data.ret == "ok")
         {
            _loc2_ = int(param1.data.appraisal);
            _loc3_ = param1.data.reward;
            this._monsterArr = param1.data.reward.monster_ary;
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc3_.belly;
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + _loc3_.experience;
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + _loc3_.prestige;
            MainData.getInstance().groupData.roleModle.addExp(_loc3_.exp);
            _loc4_ = _loc3_.bag;
            for(_loc5_ in _loc4_)
            {
               _loc6_ = ItemFactory.creatItem(_loc4_[_loc5_]);
               MainData.getInstance().bagData.setGridItem(_loc5_,_loc6_);
            }
            if(_loc2_ <= 7 || this.surplusAliveTimes == 0)
            {
               data.monster_id = 0;
            }
            sendNotification(NoticeConst.ENTER_BATTLE,param1.data.fightRet);
            sendNotification(AllBlueUtil.SC_HIT_MONSTERS,false);
            sendNotification(NoticeConst.SC_ATKMONSTER_ALLBLUE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AllBlue.22"),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
      }
      
      public function getSurBellyNumById(param1:int) : int
      {
         var _loc2_:Object = null;
         for each(_loc2_ in this._collectBellyNumArr)
         {
            if(_loc2_.materialId == param1)
            {
               return _loc2_.surBellyNum;
            }
         }
         return 0;
      }
      
      public function get collectBellyNumInfo() : Array
      {
         return this._collectBellyNumArr;
      }
      
      public function get collectItems() : Array
      {
         return this._collectItemsArr;
      }
   }
}

