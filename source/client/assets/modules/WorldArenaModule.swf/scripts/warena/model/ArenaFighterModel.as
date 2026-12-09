package warena.model
{
   import game.data.group.HeroDataUtil;
   
   public class ArenaFighterModel
   {
      
      private var _id:uint;
      
      private var _name:String;
      
      private var _modelid:uint;
      
      private var _smallHeadImgURL:String;
      
      private var _bigHeadImgURL:String;
      
      private var _level:uint;
      
      private var _position:uint;
      
      private var _protypedata:Object;
      
      private const TAG_ID:String = "uid";
      
      private const TAG_TEMPLETE_ID:String = "utid";
      
      private const TAG_POSITION:String = "position";
      
      private const TAG_LEVEL:String = "level";
      
      private const TAG_NAME:String = "uname";
      
      private const TAG_HTID:String = "master_htid";
      
      public function ArenaFighterModel()
      {
         super();
      }
      
      private function prase() : void
      {
         if(this._protypedata != null)
         {
            this._id = uint(this._protypedata[this.TAG_ID]);
            this._name = this._protypedata[this.TAG_NAME].toString();
            this._modelid = uint(this._protypedata[this.TAG_HTID]);
            this._smallHeadImgURL = HeroDataUtil.indexHeroSmallHeadImgBytid(this._modelid);
            this._bigHeadImgURL = HeroDataUtil.indexHeroBigHeadImgBytid(this._modelid);
            this._level = uint(this._protypedata[this.TAG_LEVEL]);
            this._position = uint(this._protypedata[this.TAG_POSITION]);
         }
      }
      
      public function set protypedata(param1:Object) : void
      {
         this._protypedata = param1;
         this.prase();
      }
      
      public function get id() : uint
      {
         return this._id;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function get modelid() : uint
      {
         return this._modelid;
      }
      
      public function get smallHeadImgURL() : String
      {
         return this._smallHeadImgURL;
      }
      
      public function get level() : uint
      {
         return this._level;
      }
      
      public function get position() : uint
      {
         return this._position;
      }
      
      public function get bigHeadImgURL() : String
      {
         return this._bigHeadImgURL;
      }
   }
}

