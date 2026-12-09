package game.data.skill
{
   import game.manager.UrlManager;
   
   public class SkillInfoADT
   {
      
      private var _id:uint;
      
      private var _name:String = "";
      
      private var _des:String = "";
      
      private var _iconURL:String;
      
      private var _tip:String;
      
      private var _rangeIMGURL:String;
      
      public var indexPrice:uint;
      
      public function SkillInfoADT()
      {
         super();
      }
      
      public function get id() : uint
      {
         return this._id;
      }
      
      public function set id(param1:uint) : void
      {
         var _loc2_:String = null;
         this._id = param1;
         if(this._id != 0)
         {
            this._name = SkillAndBuffXMLManager.indexSkillName(this._id);
            this._des = SkillAndBuffXMLManager.indexSkillDes(this._id);
            _loc2_ = SkillAndBuffXMLManager.indexSkillIconName(this._id);
            if(_loc2_ != null && _loc2_ != "")
            {
               this._iconURL = UrlManager.getSkillUrl(_loc2_);
            }
            else
            {
               this._iconURL = null;
            }
            this._tip = SkillAndBuffXMLManager.indexSkillTip(this._id);
            _loc2_ = null;
            _loc2_ = SkillAndBuffXMLManager.indexSkillRangeImg(this._id);
            if(_loc2_ != null && _loc2_ != "")
            {
               this._rangeIMGURL = UrlManager.getSkillUrl(_loc2_);
            }
            else
            {
               this._rangeIMGURL = null;
            }
         }
      }
      
      public function get isNull() : Boolean
      {
         return this._id <= 0;
      }
      
      public function get iconURL() : String
      {
         return this._iconURL;
      }
      
      public function get rangeIMGURL() : String
      {
         return this._rangeIMGURL;
      }
      
      public function get des() : String
      {
         return this._des;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function get tip() : String
      {
         return this._tip;
      }
   }
}

