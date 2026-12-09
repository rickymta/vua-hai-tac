package game.data.dressRoom
{
   import game.data.BindableData;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.NetConst;
   
   public class FashionRoomData extends BindableData
   {
      
      public var fashionNum:int;
      
      private var fashionArr:Array = [];
      
      private var properIdArr:Array = [];
      
      private var properValueArr:Array = [];
      
      private var propertyStr:String = "";

      // Ruffle patch, see upDataValue().
      private var _appendedFNum:Object = {};
      
      public function FashionRoomData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_FASHION_ROOM;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:Object = null;
         if(param1 != null)
         {
            for(_loc2_ in param1.info)
            {
               _loc3_ = new Object();
               _loc3_.id = _loc2_;
               this.fashionArr.push(_loc3_);
            }
            this.fashionNum = this.fashionArr.length;
         }
      }
      
      public function proPertyValue(param1:int) : int
      {
         if(this.fashionNum == 0)
         {
            return 0;
         }
         if(this.propertyStr == "")
         {
            this.upDataValue(this.fashionNum);
         }
         var _loc2_:int = this.properIdArr.indexOf(param1);
         if(_loc2_ != -1)
         {
            return this.properValueArr[_loc2_];
         }
         return 0;
      }
      
      public function updataNum() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_GETDRESS_VALUE_ENTERGAME);
      }
      
      public function upDataValue(param1:int) : void
      {
         var htid:int = 0;
         var propertyStr:String = null;
         var propertyArr:Array = null;
         var lastProArr:Array = null;
         var i:int = 0;
         var fNum:int = param1;
         // Ruffle patch: upDataValue() assigns a local propertyStr, so this.propertyStr stays ""
         // and proPertyValue() calls it on every lookup; each call appended the same values
         // again (indexOf over an ever-growing array). Appending a fNum a second time never
         // changes what indexOf finds, so it is skipped. Results are identical.
         if(this._appendedFNum[fNum])
         {
            return;
         }
         this._appendedFNum[fNum] = true;
         htid = 11001;
         propertyStr = XmlManager.fashionPrizeXML.children().(@htid == htid).attribute("property" + fNum);
         propertyArr = propertyStr.split(",");
         lastProArr = [];
         i = 0;
         while(i < propertyArr.length)
         {
            lastProArr.push(propertyArr[i].split("|"));
            this.properIdArr.push(int(lastProArr[i][0]));
            this.properValueArr.push(int(lastProArr[i][1]));
            i++;
         }
      }
   }
}

