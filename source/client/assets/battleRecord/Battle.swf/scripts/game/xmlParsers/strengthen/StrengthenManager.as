package game.xmlParsers.strengthen
{
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.items.Equipment;
   import game.manager.XmlManager;
   
   public final class StrengthenManager
   {
      
      private static var _xml:XML;
      
      public function StrengthenManager()
      {
         super();
      }
      
      public static function initData(param1:XML) : void
      {
         _xml = param1;
      }
      
      public static function getStrengthenParams(param1:Equipment) : IStrengthenParams
      {
         var strengthID:int;
         var data:XML;
         var equipment:Equipment = param1;
         if(_xml == null)
         {
            initData(XmlManager.getXml("reinforce_fee"));
         }
         strengthID = IEquipmentInterface(equipment.template).strengthenFeeID;
         data = _xml.children().(@id == strengthID)[0];
         return new StrengthenParams(data,equipment.reinforce_level + 1);
      }
      
      public static function getItemReforceLVByBelly(param1:int, param2:int) : int
      {
         var data:XML = null;
         var strengthID:int = param1;
         var hasBelly:int = param2;
         var i:uint = 0;
         var lv:int = 0;
         while(hasBelly > 0)
         {
            data = _xml.children().(@id == strengthID)[0];
            hasBelly -= data.children().(@lv == lv + 1)[0].@needBely;
            if(hasBelly >= 0)
            {
               lv++;
            }
         }
         return lv;
      }
      
      public static function getItemSellNum(param1:int, param2:int, param3:int) : int
      {
         var data:XML = null;
         var foreData:XMLList = null;
         var len:int = 0;
         var i:uint = 0;
         var strengthID:int = param1;
         var reinforce_level:int = param2;
         var sell:int = param3;
         if(_xml == null)
         {
            initData(XmlManager.getXml("reinforce_fee"));
         }
         data = _xml.children().(@id == strengthID)[0];
         if(!data)
         {
            throw new Error("错误的强化费用表ID：" + strengthID);
         }
         foreData = data.children().(@lv <= reinforce_level);
         len = foreData.length();
         i = 0;
         while(i < len)
         {
            sell += int(foreData[i].@needBely);
            i++;
         }
         return sell;
      }
   }
}

import game.clientTrace;
import game.xmlParsers.strengthen.IStrengthenParams;

class StrengthenParams implements IStrengthenParams
{
   
   private static const REDUCE_MODULUS:Number = 0.8;
   
   private var _level:int;
   
   private var _needBely:int;
   
   private var _needItem:int;
   
   private var _num:int;
   
   private var _data:XML;
   
   public function StrengthenParams(param1:XML, param2:int)
   {
      var xml:XML = null;
      var data:XML = param1;
      var reinforceLevel:int = param2;
      super();
      this._data = data;
      xml = data.children().(@lv == reinforceLevel)[0];
      if(xml == null)
      {
         return;
      }
      this._level = xml.@lv;
      this._needBely = xml.@needBely;
      if(xml.hasOwnProperty("@itemID"))
      {
         this._needItem = xml.@itemID;
         this._num = xml.@num;
      }
   }
   
   public function get num() : int
   {
      return this._num;
   }
   
   public function get level() : int
   {
      return this._level;
   }
   
   public function get needBely() : int
   {
      return this._needBely;
   }
   
   public function get needItem() : int
   {
      return this._needItem;
   }
   
   public function reduceLvGetBely(param1:int = 1) : int
   {
      var i:int;
      var backBely:int = 0;
      var numLV:int = param1;
      if(this._level < numLV)
      {
         clientTrace("要降的等级超过现有等级");
         numLV = int(this._level);
      }
      i = 0;
      while(i < numLV)
      {
         backBely += int(this._data.children().(@lv == _level - i)[0].@needBely);
         i++;
      }
      return backBely * REDUCE_MODULUS;
   }
}
