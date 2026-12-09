package game.items.framework.items
{
   import game.data.group.HeroDataUtil;
   import game.items.framework.templates.Template_Dress;
   
   public class FashionDress extends game.items.framework.items.Item
   {
      
      public static const ROLEMODEL_TYPE:int = 1;
      
      protected var addValueDic:Object;
      
      protected var addValueUpDic:Object;
      
      protected var canDressHeroList:Array;
      
      protected var heroMaterialTo:Object;
      
      public var _reinforce_level:int;
      
      private var _feinforceitems:Object;
      
      public function FashionDress(param1:*)
      {
         super(param1);
         this.praseData();
      }
      
      public static function getDressShowInfo(param1:String) : String
      {
         var _loc2_:String = "";
         var _loc3_:Array = param1.split(",");
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_ += HeroDataUtil.indexHeroNameByString(_loc3_[_loc5_].split("|")[0]) + "\n";
            _loc5_++;
         }
         return _loc2_;
      }
      
      public function get feinforceitems() : Object
      {
         return this._feinforceitems;
      }
      
      public function set feinforceitems(param1:Object) : void
      {
         this._feinforceitems = param1;
      }
      
      public function get reinforce_level() : int
      {
         return this._reinforce_level;
      }
      
      public function set reinforce_level(param1:int) : void
      {
         this._reinforce_level = param1;
      }
      
      protected function praseData() : void
      {
         var _loc4_:Array = null;
         this.heroMaterialTo = new Object();
         this.canDressHeroList = [];
         var _loc1_:Array = Template_Dress(template).canDressHero.split(",");
         var _loc2_:uint = _loc1_.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc3_].split("|");
            this.canDressHeroList[_loc3_] = _loc4_[0];
            this.heroMaterialTo[uint(_loc4_[0])] = _loc4_[1];
            _loc3_++;
         }
         this.getAddPropertyDic();
      }
      
      protected function getAddPropertyDic() : void
      {
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         this.addValueDic = new Object();
         this.addValueUpDic = new Object();
         var _loc1_:Array = Template_Dress(template).improveProperty.split(",");
         var _loc2_:Array = Template_Dress(template).grownUp.split(",");
         var _loc3_:int = int(_loc1_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc1_[_loc4_].split("|");
            _loc6_ = _loc2_[_loc4_].split("|");
            this.addValueDic[uint(_loc5_[0])] = int(_loc5_[1]);
            this.addValueUpDic[uint(_loc6_[0])] = int(_loc6_[1]);
            _loc4_++;
         }
      }
      
      public function get dressType() : int
      {
         return Template_Dress(template).dressType;
      }
      
      public function get lvLimit() : int
      {
         return Template_Dress(template).lvLimit;
      }
      
      public function get canSplit() : Boolean
      {
         return Template_Dress(template).canSplit;
      }
      
      public function get type() : int
      {
         return Template_Dress(template).type;
      }
      
      public function get canDressHero() : Array
      {
         return this.canDressHeroList;
      }
      
      public function indexHeroCanDress(param1:String) : int
      {
         return this.canDressHeroList.indexOf(param1);
      }
      
      public function getHeroMaterialToByhtid(param1:int) : String
      {
         var _loc2_:String = this.heroMaterialTo[param1];
         if(_loc2_ != null)
         {
            return _loc2_;
         }
         return "";
      }
      
      public function getAddValueByPropertyID(param1:int) : Number
      {
         if(this.addValueDic == null)
         {
            this.getAddPropertyDic();
         }
         if(this.addValueDic[param1] != null)
         {
            return this.addValueDic[param1] + this.addValueUpDic[param1] * this.reinforce_level;
         }
         return 0;
      }
      
      public function isShowEver() : Boolean
      {
         return Template_Dress(template).showEver == 1;
      }
      
      public function isChangeModel() : Boolean
      {
         return Template_Dress(template).isChangeModel == 1;
      }
      
      override public function clone() : game.items.framework.items.Item
      {
         return new FashionDress(data);
      }
   }
}

