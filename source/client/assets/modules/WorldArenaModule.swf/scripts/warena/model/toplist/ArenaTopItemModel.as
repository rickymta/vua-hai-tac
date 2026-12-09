package warena.model.toplist
{
   import game.data.group.HeroDataUtil;
   
   public class ArenaTopItemModel
   {
      
      private static const TAG_ID:String = "uid";
      
      private static const TAG_TEMPLETE_ID:String = "utid";
      
      private static const TAG_HERO_TEMPLETE_ID:String = "master_htid";
      
      private static const TAG_POSITION:String = "position";
      
      private static const TAG_LEVEL:String = "level";
      
      private static const TAG_NAME:String = "uname";
      
      private var _data:Object;
      
      public var uid:uint;
      
      public var mid:uint;
      
      public var position:String;
      
      public var name:String;
      
      public var level:String;
      
      public var imgURL:String;
      
      private var _utid:uint;
      
      public function ArenaTopItemModel()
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
         this.prase();
      }
      
      private function prase() : void
      {
         this.uid = uint(this.data[TAG_ID]);
         this.mid = uint(this.data[TAG_HERO_TEMPLETE_ID]);
         this.position = String(this.data[TAG_POSITION]);
         this.name = this.data[TAG_NAME].toString();
         this.level = String(this.data[TAG_LEVEL]);
         this._utid = uint(this.data[TAG_TEMPLETE_ID]);
         this.imgURL = HeroDataUtil.indexHeroSmallHeadImgBytid(this.mid).toString();
      }
      
      public function get utid() : uint
      {
         return this._utid;
      }
   }
}

