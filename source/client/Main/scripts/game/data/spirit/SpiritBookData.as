package game.data.spirit
{
   import flash.utils.Dictionary;
   import game.data.BindableData;
   import game.manager.XmlManager;
   import game.net.NetConst;
   
   public class SpiritBookData extends BindableData
   {
      
      private var valueDic:Dictionary;
      
      public var hasSpiritIdArr:Array = [];
      
      public function SpiritBookData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GET_SPIRITBOOKINFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         if(param1 != null)
         {
            this.hasSpiritIdArr = this.praseObj(param1);
         }
         this.totalPropValueAdd();
      }
      
      private function praseObj(param1:Object) : Array
      {
         var _loc3_:String = null;
         var _loc2_:Array = [];
         for(_loc3_ in param1.ids)
         {
            _loc2_.push(int(_loc3_));
         }
         return _loc2_;
      }
      
      public function totalPropValueAdd() : void
      {
         var addIdValueArr:Array;
         var m:int;
         var curId:String = null;
         var curXmlList:XMLList = null;
         var curAddArr:Array = null;
         var t:int = 0;
         var littArr:Array = null;
         var curIdArr:Array = this.hasSpiritIdArr;
         this.valueDic = new Dictionary();
         addIdValueArr = [];
         m = 0;
         while(m < curIdArr.length)
         {
            curId = curIdArr[m];
            curXmlList = XmlManager.geniusXml.children().(@id == curId);
            curAddArr = String(curXmlList.attribute("get_const_property")).split(",");
            t = 0;
            while(t < curAddArr.length)
            {
               littArr = String(curAddArr[t]).split("|");
               if(this.valueDic[littArr[0]])
               {
                  this.valueDic[littArr[0]] += int(littArr[1]);
               }
               else
               {
                  this.valueDic[littArr[0]] = int(littArr[1]);
               }
               t++;
            }
            m++;
         }
      }
      
      public function fightForceSpiritBookAdd(param1:int) : int
      {
         if(this.valueDic == null)
         {
            return 0;
         }
         var _loc2_:int = 0;
         if(param1 == 0)
         {
            return _loc2_;
         }
         var _loc3_:String = String(param1);
         if(this.valueDic[_loc3_])
         {
            return int(this.valueDic[_loc3_]);
         }
         return _loc2_;
      }
   }
}

