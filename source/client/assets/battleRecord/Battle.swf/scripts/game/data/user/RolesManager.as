package game.data.user
{
   import game.Environment;
   import game.manager.XmlManager;
   
   public class RolesManager
   {
      
      private static var _instance:RolesManager;
      
      private var _protoData:XML;
      
      private const TAG_ANME:String = "name";
      
      private const TAG_ID:String = "id";
      
      private const TAG_DESC:String = "desc";
      
      private const TAG_ICON:String = "icon";
      
      private const TAG_UIID:String = "uiID";
      
      private const TAG_SEX:String = "sex";
      
      private const TAG_HTID:String = "htid";
      
      private const TAG_HALFBODYID:String = "halfBodyID";
      
      private const TAG_BODYID:String = "bodyID";
      
      private const TAG_X:String = "x";
      
      private const TAG_Y:String = "y";
      
      private const TAG_IMGID:String = "imgID";
      
      private const TAG_HALFBODYID2:String = "halfBodyID2";
      
      public function RolesManager()
      {
         super();
         if(!this._protoData)
         {
            this._protoData = XmlManager.roleConf;
         }
      }
      
      public static function get instance() : RolesManager
      {
         _instance = _instance || new RolesManager();
         return _instance;
      }
      
      public function set protoData(param1:XML) : void
      {
         this._protoData = param1;
      }
      
      public function getRolesNum() : int
      {
         return this._protoData.children().length();
      }
      
      public function getRolesID() : Vector.<int>
      {
         var _loc2_:XML = null;
         var _loc1_:Vector.<int> = new Vector.<int>();
         for each(_loc2_ in this._protoData.children())
         {
            _loc1_.push(int(_loc2_.attribute(this.TAG_ID)));
         }
         return _loc1_;
      }
      
      public function getRoleSexByID(param1:int) : String
      {
         var id:int = param1;
         return String(this._protoData.children().(attribute(TAG_ID) == id).attribute(this.TAG_SEX));
      }
      
      public function getNameByID(param1:int) : String
      {
         var id:int = param1;
         return String(this._protoData.children().(attribute(TAG_ID) == id).attribute(this.TAG_ANME));
      }
      
      public function getDescByID(param1:int) : String
      {
         var id:int = param1;
         return String(this._protoData.children().(attribute(TAG_ID) == id).attribute(this.TAG_DESC));
      }
      
      public function getCurXByID(param1:int) : Number
      {
         var id:int = param1;
         return Number(this._protoData.children().(attribute(TAG_ID) == id).attribute(this.TAG_X));
      }
      
      public function getCurYByID(param1:int) : Number
      {
         var id:int = param1;
         return Number(this._protoData.children().(attribute(TAG_ID) == id).attribute(this.TAG_Y));
      }
      
      public function getIconByID(param1:int) : String
      {
         var id:int = param1;
         return String(this._protoData.children().(attribute(TAG_ID) == id).attribute(this.TAG_ICON));
      }
      
      public function getRolesImgIDByID(param1:int) : int
      {
         var id:int = param1;
         return int(this._protoData.children().(attribute(TAG_ID) == id).attribute(this.TAG_IMGID));
      }
      
      public function getBodyByID(param1:int) : String
      {
         var id:int = param1;
         return String(this._protoData.children().(attribute(TAG_ID) == id).attribute(this.TAG_BODYID));
      }
      
      public function getHalfBodyByID(param1:int) : String
      {
         var id:int = param1;
         return String(this._protoData.children().(attribute(TAG_ID) == id).attribute(this.TAG_HALFBODYID));
      }
      
      public function getHalfBodyByID2(param1:int) : String
      {
         var id:int = param1;
         return String(this._protoData.children().(attribute(TAG_ID) == id).attribute(this.TAG_HALFBODYID2));
      }
      
      public function getSexIsMan(param1:int) : Boolean
      {
         var id:int = param1;
         return Boolean(int(this._protoData.children().(attribute(TAG_ID) == id).attribute(this.TAG_SEX)) == Environment.MAN);
      }
      
      public function getUserHeroTID(param1:int) : int
      {
         var htid:int = 0;
         var id:int = param1;
         htid = int(this._protoData.children().(attribute(TAG_ID) == id).attribute(this.TAG_HTID));
         return htid;
      }
      
      public function getUserHeroImgByHtid(param1:int) : String
      {
         var htid:int = param1;
         return String(this._protoData.children().(attribute(TAG_HTID) == htid).attribute(this.TAG_ICON));
      }
      
      public function getUserRewardIcon(param1:int) : String
      {
         var id:int = param1;
         return String(this._protoData.children().(attribute(TAG_ID) == id).attribute("rewardIcon"));
      }
   }
}

