package valuableBook.bookManager
{
   import game.xmlParsers.valuableBook.ValuableBookManager;
   
   public class BookManager
   {
      
      private static var _bookXml:XMLList;
      
      private static var _bookNodeIdArr:Array = [];
      
      private static var _openNodeListArr:Array = [];
      
      private static var _openNodeIds:Array = [];
      
      private static var _curLastIndex:int = 0;
      
      public static var isOpenAll:Boolean = false;
      
      public function BookManager()
      {
         super();
      }
      
      public static function initXmlData() : void
      {
         _bookXml = ValuableBookManager.bookXML;
         _bookNodeIdArr = ValuableBookManager.bookNodeIdArr;
      }
      
      public static function getOpenNodeInfo(param1:Array) : Array
      {
         var _loc2_:int = 0;
         if(param1.length == 0)
         {
            setNodeInfobyId(_bookNodeIdArr[0],false);
            isOpenAll = false;
         }
         else
         {
            for each(_loc2_ in _bookNodeIdArr)
            {
               if(param1.indexOf(_loc2_) != -1)
               {
                  changeTaskStatus(_loc2_);
                  if(_openNodeIds.indexOf(_loc2_) == -1)
                  {
                     _curLastIndex = _bookNodeIdArr.indexOf(_loc2_);
                     setNodeInfobyId(_loc2_,true);
                  }
               }
            }
            if(_curLastIndex != _bookNodeIdArr.length - 1)
            {
               setNodeInfobyId(_bookNodeIdArr[_curLastIndex + 1],false);
               isOpenAll = false;
            }
            else
            {
               isOpenAll = true;
            }
         }
         return _openNodeListArr;
      }
      
      private static function changeTaskStatus(param1:int) : void
      {
         var _loc2_:Object = null;
         for each(_loc2_ in _openNodeListArr)
         {
            if(_loc2_.id == param1 && !_loc2_.isFinish)
            {
               _loc2_.isFinish = true;
               _curLastIndex = _bookNodeIdArr.indexOf(param1);
            }
         }
      }
      
      private static function setNodeInfobyId(param1:int, param2:Boolean) : void
      {
         var nodeXml:XMLList;
         var nodeInfo:Object = null;
         var descArr:Array = null;
         var iconArr:Array = null;
         var nodeId:int = param1;
         var isFinish:Boolean = param2;
         if(_openNodeIds.indexOf(nodeId) != -1)
         {
            return;
         }
         nodeXml = _bookXml.(@nodeId == nodeId);
         nodeInfo = new Object();
         nodeInfo.id = int(nodeXml.@nodeId);
         nodeInfo.openTips = nodeXml.@openTips;
         if(nodeXml.@descText != "")
         {
            descArr = nodeXml.@descText.split("|");
            nodeInfo.descText1 = descArr[0];
            nodeInfo.descText2 = descArr[1];
            nodeInfo.isFinish = isFinish ? true : false;
         }
         else
         {
            nodeInfo.descText1 = "";
            nodeInfo.descText2 = "";
         }
         if(nodeXml.@iconUrl != "")
         {
            iconArr = nodeXml.@iconUrl.split("|");
            nodeInfo.iconUrl = iconArr;
         }
         else
         {
            nodeInfo.iconUrl = [];
         }
         nodeInfo.belly = int(nodeXml.@belly);
         nodeInfo.experence = int(nodeXml.@experence);
         if(nodeXml.@itemId != "")
         {
            nodeInfo.itemId = nodeXml.@itemId.split("|");
            nodeInfo.hasItem = true;
         }
         else
         {
            nodeInfo.itemId = [];
            nodeInfo.hasItem = false;
         }
         _openNodeListArr.push(nodeInfo);
         _openNodeIds.push(int(nodeXml.@nodeId));
      }
      
      public static function getNodeInfoById(param1:int) : Object
      {
         var _loc2_:Object = null;
         for each(_loc2_ in _openNodeListArr)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
   }
}

