package mvc.proxys
{
   public class Soul
   {
      
      private var _blueSoul:int;
      
      private var _purpleSoul:int;
      
      private var _greenSoul:int;
      
      private var _level:int;
      
      private var _va_soul:Array;
      
      private var _convert_rate:int;
      
      private var _gold_num:int;
      
      private var _belly_cfg:int;
      
      private var _vip_gold_num:int;
      
      private var _belly_num:int;
      
      private var _belly_accum:int;
      
      public function Soul()
      {
         super();
      }
      
      public function get belly_num() : int
      {
         return this._belly_num;
      }
      
      public function set belly_num(param1:int) : void
      {
         this._belly_num = param1;
      }
      
      public function get vip_gold_num() : int
      {
         return this._vip_gold_num;
      }
      
      public function set vip_gold_num(param1:int) : void
      {
         this._vip_gold_num = param1;
      }
      
      public function get belly_cfg() : int
      {
         return this._belly_cfg;
      }
      
      public function set belly_cfg(param1:int) : void
      {
         this._belly_cfg = param1;
      }
      
      public function get gold_num() : int
      {
         return this._gold_num;
      }
      
      public function set gold_num(param1:int) : void
      {
         this._gold_num = param1;
      }
      
      public function get convert_rate() : int
      {
         return this._convert_rate;
      }
      
      public function set convert_rate(param1:int) : void
      {
         this._convert_rate = param1;
      }
      
      public function get blueSoul() : int
      {
         return this._blueSoul;
      }
      
      public function set blueSoul(param1:int) : void
      {
         this._blueSoul = param1;
      }
      
      public function get purpleSoul() : int
      {
         return this._purpleSoul;
      }
      
      public function set purpleSoul(param1:int) : void
      {
         this._purpleSoul = param1;
      }
      
      public function get greenSoul() : int
      {
         return this._greenSoul;
      }
      
      public function set greenSoul(param1:int) : void
      {
         this._greenSoul = param1;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function set level(param1:int) : void
      {
         this._level = param1;
      }
      
      public function get va_soul() : Array
      {
         return this._va_soul;
      }
      
      public function set va_soul(param1:Array) : void
      {
         this._va_soul = param1;
      }
      
      public function get belly_accum() : int
      {
         return this._belly_accum;
      }
      
      public function set belly_accum(param1:int) : void
      {
         this._belly_accum = param1;
      }
   }
}

