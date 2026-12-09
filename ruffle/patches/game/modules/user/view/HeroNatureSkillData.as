package game.modules.user.view
{
   import flash.utils.Dictionary;
   import game.manager.XmlManager;
   
   public class HeroNatureSkillData
   {
      
      private var _name:String;
      
      private var _icon:String;
      
      private var _description:String;
      
      private var _preview:String;
      
      public var changePropertyID:Array = [];
      
      public var increasePerLv:Array = [];
      
      private var _skillId:int;
      
      private var _id:int;
      
      private var _lv:int;
      
      private var _lock:int;
      
      private var promotion1:String;
      
      private var promotion2:String;
      
      private var _addValue:Dictionary;
      
      // Ruffle patch: setInfo() ran the E4X filter heroTalentXml.children().(@id == x) and is
      // called ~60 times per hero while stats are computed (HeroPropertyCalculator). Same lookup
      // (first node whose numeric id equals x) from an index built once.
      private static var _index:Object;

      private static var _indexOf:XML;

      private static function talentNode(param1:int) : XML
      {
         var node:XML = null;
         var n:Number = NaN;
         var key:String = null;
         if(_index == null || _indexOf != XmlManager.heroTalentXml)
         {
            _index = {};
            _indexOf = XmlManager.heroTalentXml;
            for each(node in XmlManager.heroTalentXml.children())
            {
               if(node.@id.length() > 0)
               {
                  n = Number(String(node.@id));
                  if(!isNaN(n))
                  {
                     key = String(n);
                     if(!_index.hasOwnProperty(key))
                     {
                        _index[key] = node;
                     }
                  }
               }
            }
         }
         key = String(Number(param1));
         return _index.hasOwnProperty(key) ? _index[key] : null;
      }

      public function HeroNatureSkillData()
      {
         super();
      }
      
      public function setInfo(param1:int, param2:int) : void
      {
         var curXml:XML;
         var curHeroId:int = param1;
         var tlentId:int = param2;
         if(curHeroId == 0)
         {
            return;
         }
         if(tlentId == 0)
         {
            return;
         }
         curXml = talentNode(tlentId);
         this.id = curXml.@id;
         this.lv = curXml.@level;
         this.icon = curXml.@icon;
         this.skillId = curXml.@skillId;
         this._description = curXml.@skillDepict;
         this.name = curXml.@name;
         this._preview = curXml.@preview;
         this.promotion1 = curXml.@promotion1;
         this.promotion2 = curXml.@promotion2;
         this.properArr(curXml.@propertyType1);
      }
      
      private function properArr(param1:String) : void
      {
         var _loc4_:Array = null;
         this.changePropertyID = [];
         this.increasePerLv = [];
         var _loc2_:Array = param1.split(",");
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = String(_loc2_[_loc3_]).split("|");
            this.changePropertyID.push(_loc4_[0]);
            this.increasePerLv.push(_loc4_[1]);
            _loc3_++;
         }
      }
      
      public function getHeroNatureSkillPropertyValue(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:Array = this.promotion1.split("|");
         if(int(_loc3_[0]) == param1)
         {
            _loc2_ += int(_loc3_[1]);
         }
         var _loc4_:Array = this.promotion2.split("|");
         if(int(_loc4_[0]) == param1)
         {
            _loc2_ += int(_loc4_[1]);
         }
         if(this.changePropertyID.length == 0)
         {
            return _loc2_;
         }
         var _loc5_:int = this.changePropertyID.indexOf(String(param1));
         if(_loc5_ != -1)
         {
            _loc2_ += int(this.increasePerLv[_loc5_]);
         }
         return _loc2_;
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
      
      public function get lv() : int
      {
         return this._lv;
      }
      
      public function set lv(param1:int) : void
      {
         this._lv = param1;
      }
      
      public function get lock() : int
      {
         return this._lock;
      }
      
      public function set lock(param1:int) : void
      {
         this._lock = param1;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         this._name = param1;
      }
      
      public function get icon() : String
      {
         return this._icon;
      }
      
      public function set icon(param1:String) : void
      {
         this._icon = param1;
      }
      
      public function get description() : String
      {
         return this._description;
      }
      
      public function set description(param1:String) : void
      {
         this._description = param1;
      }
      
      public function get preview() : String
      {
         return this._preview;
      }
      
      public function set preview(param1:String) : void
      {
         this._preview = param1;
      }
      
      public function get skillId() : int
      {
         return this._skillId;
      }
      
      public function set skillId(param1:int) : void
      {
         this._skillId = param1;
      }
   }
}

