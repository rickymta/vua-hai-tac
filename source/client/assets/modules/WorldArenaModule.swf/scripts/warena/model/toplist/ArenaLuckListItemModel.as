package warena.model.toplist
{
   import game.data.group.HeroDataUtil;
   import mmo.ui.control.PopUpCenter;
   import warena.util.ObjectPropertyChecker;
   
   public class ArenaLuckListItemModel
   {
      
      private static const TAG_ID:String = "uid";
      
      private static const TAG_TEMPLETE_ID:String = "master_htid";
      
      private static const TAG_UTID_ID:String = "utid";
      
      private static const TAG_POSITION:String = "position";
      
      private static const TAG_GOLD:String = "gold";
      
      private static const TAG_NAME:String = "uname";
      
      private var _data:Object;
      
      public var uid:uint = 0;
      
      public var mid:uint = 0;
      
      public var position:String;
      
      public var nameOfPlayer:String = "";
      
      public var gold:String;
      
      public var imgURL:String = "";
      
      public var utid:uint;
      
      public function ArenaLuckListItemModel()
      {
         super();
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function set data(param1:Object) : void
      {
         this._data = param1;
         var _loc2_:Array = [TAG_POSITION,TAG_GOLD];
         if(ObjectPropertyChecker.checkObjectProperties(this._data,_loc2_))
         {
            this.prase();
         }
         else
         {
            PopUpCenter.alertWin("竞技场->后端错误->数据不完整->" + ObjectPropertyChecker.getObjectNoneProperties(this._data,_loc2_) + "::bug id : 2012-1-13 16:10:12");
         }
      }
      
      private function prase() : void
      {
         this.uid = uint(this.data[TAG_ID]);
         this.mid = uint(this.data[TAG_TEMPLETE_ID]);
         this.position = String(this.data[TAG_POSITION]);
         this.utid = uint(this.data[TAG_UTID_ID]);
         if(this.data.hasOwnProperty(TAG_NAME))
         {
            this.nameOfPlayer = this.data[TAG_NAME];
         }
         else
         {
            this.nameOfPlayer = "";
         }
         this.gold = String(this.data[TAG_GOLD]);
         if(this.mid != 0)
         {
            this.imgURL = HeroDataUtil.indexHeroSmallHeadImgBytid(this.mid).toString();
         }
         else
         {
            this.imgURL = "";
         }
      }
   }
}

