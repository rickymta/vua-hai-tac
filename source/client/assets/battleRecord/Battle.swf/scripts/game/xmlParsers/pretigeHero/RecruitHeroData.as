package game.xmlParsers.pretigeHero
{
   import game.data.group.HeroDetailData;
   
   public class RecruitHeroData extends HeroDetailData
   {
      
      private var _actived:Boolean;
      
      private var _canAvtive:Boolean;
      
      private var _needPretige:int;
      
      private var _camp:int;
      
      private var _dialog:String;
      
      private var _notice:Boolean;
      
      private var _openLevel:int;
      
      public function RecruitHeroData(param1:Object)
      {
         var _loc2_:String = null;
         for(_loc2_ in param1)
         {
            this[_loc2_] = param1[_loc2_];
         }
         super(new Object(),null,true);
      }
      
      public function get openLevel() : int
      {
         return this._openLevel;
      }
      
      public function set openLevel(param1:int) : void
      {
         this._openLevel = param1;
      }
      
      public function get camp() : int
      {
         return this._camp;
      }
      
      public function set camp(param1:int) : void
      {
         this._camp = param1;
      }
      
      public function get needPretige() : int
      {
         return this._needPretige;
      }
      
      public function set needPretige(param1:int) : void
      {
         this._needPretige = param1;
      }
      
      public function get canAvtive() : Boolean
      {
         return this._canAvtive;
      }
      
      public function set canAvtive(param1:Boolean) : void
      {
         this._canAvtive = param1;
      }
      
      public function get actived() : Boolean
      {
         return this._actived;
      }
      
      public function set actived(param1:Boolean) : void
      {
         this._actived = param1;
      }
      
      public function get dialog() : String
      {
         return this._dialog;
      }
      
      public function set dialog(param1:String) : void
      {
         this._dialog = param1;
      }
      
      public function get notice() : Boolean
      {
         return this._notice;
      }
      
      public function set notice(param1:Boolean) : void
      {
         this._notice = param1;
      }
   }
}

