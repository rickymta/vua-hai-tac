package game.modules.groupwar.waroperation.model.vo
{
   public class TextureNameVO
   {
      
      private var _bgAndPortals:String;
      
      private var _frontRolePrefix:String;
      
      private var _backRolePrefix:String;
      
      private var _hit1:String;
      
      private var _flyLeft:String;
      
      private var _flyRight:String;
      
      public function TextureNameVO()
      {
         super();
      }
      
      public function get bgAndPortals() : String
      {
         return this._bgAndPortals;
      }
      
      public function set bgAndPortals(param1:String) : void
      {
         this._bgAndPortals = param1;
      }
      
      public function get frontRolePrefix() : String
      {
         return this._frontRolePrefix;
      }
      
      public function set frontRolePrefix(param1:String) : void
      {
         this._frontRolePrefix = param1;
      }
      
      public function get backRolePrefix() : String
      {
         return this._backRolePrefix;
      }
      
      public function set backRolePrefix(param1:String) : void
      {
         this._backRolePrefix = param1;
      }
      
      public function get flyLeft() : String
      {
         return this._flyLeft;
      }
      
      public function set flyLeft(param1:String) : void
      {
         this._flyLeft = param1;
      }
      
      public function get flyRight() : String
      {
         return this._flyRight;
      }
      
      public function set flyRight(param1:String) : void
      {
         this._flyRight = param1;
      }
      
      public function get hit1() : String
      {
         return this._hit1;
      }
      
      public function set hit1(param1:String) : void
      {
         this._hit1 = param1;
      }
   }
}

