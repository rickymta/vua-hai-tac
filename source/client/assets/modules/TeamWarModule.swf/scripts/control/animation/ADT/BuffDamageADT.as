package control.animation.ADT
{
   public class BuffDamageADT
   {
      
      private var _id:uint;
      
      private var _type:int;
      
      private var _damage:int;
      
      private var TAG_ID:String = "bufferId";
      
      private var TAG_TYPE:String = "type";
      
      private var TAG_DAMAGE:String = "data";
      
      private var source:Object;
      
      public function BuffDamageADT(param1:Object)
      {
         super();
         this.source = param1;
         this._type = uint(this.getTagValue(this.TAG_TYPE));
         this._damage = int(this.getTagValue(this.TAG_DAMAGE));
         this._id = uint(this.getTagValue(this.TAG_ID));
      }
      
      private function getTagValue(param1:String) : *
      {
         if(Boolean(this.source) && this.source.hasOwnProperty(param1))
         {
            return this.source[param1];
         }
         return null;
      }
      
      public function get id() : uint
      {
         return this._id;
      }
      
      public function get type() : int
      {
         return this._type;
      }
      
      public function get damage() : int
      {
         return this._damage;
      }
      
      public function get isHpChange() : Boolean
      {
         if(this.type == 9)
         {
            return true;
         }
         return false;
      }
      
      public function get isRageChange() : Boolean
      {
         if(this.type == 28)
         {
            return true;
         }
         return false;
      }
   }
}

