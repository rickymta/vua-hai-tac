package game.items
{
   import flash.utils.Dictionary;
   
   public class ItemTemplate implements IDescription
   {
      
      private static const ITEM_TEMPLATES_DIC:Dictionary = new Dictionary();
      
      private static const TABLE:String = "\t";
      
      private var _superTemplates:Vector.<String>;
      
      private var _id:String;
      
      private var _functions:Vector.<String>;
      
      private var _description:String;
      
      private var _name:String;
      
      public function ItemTemplate(param1:String, param2:String, param3:Multiton, param4:Vector.<String> = null, param5:Vector.<String> = null, param6:String = "")
      {
         super();
         if(!param3)
         {
            throw new Error("不要尝试实例化该类,该类实例通过静态方法getTemplate获得");
         }
         this._id = param1;
         this._name = param2;
         this._superTemplates = param4;
         this._functions = param5.slice();
         this._description = param6;
      }
      
      public static function initialization(param1:XML) : void
      {
         var _loc2_:XML = null;
         for each(_loc2_ in param1.children())
         {
            addTemplate(creatTemplate(_loc2_));
         }
      }
      
      private static function creatTemplate(param1:XML) : ItemTemplate
      {
         var filterFun:Function = null;
         var templateData:XML = param1;
         filterFun = function(param1:*, param2:int, param3:Vector.<String>):Boolean
         {
            return param1 != 0;
         };
         var functions:Vector.<String> = parseAttribute(templateData,"functions");
         var superTemplates:Vector.<String> = parseAttribute(templateData,"superTemplates");
         functions = functions.filter(filterFun);
         superTemplates = superTemplates.filter(filterFun);
         if(superTemplates.indexOf(String(templateData.@id)) != -1)
         {
            throw new Error("一个模板的超模板不能是自己.模板id:" + templateData.@id);
         }
         return new ItemTemplate(templateData.@id,templateData.@name,new Multiton(),superTemplates,functions,templateData.@description);
      }
      
      private static function parseAttribute(param1:XML, param2:String) : Vector.<String>
      {
         var _loc3_:Vector.<String> = null;
         if(param1.hasOwnProperty("@" + param2))
         {
            _loc3_ = Vector.<String>(String(param1.attribute(param2)).split(","));
         }
         return _loc3_;
      }
      
      private static function addTemplate(param1:ItemTemplate) : void
      {
         var _loc2_:String = param1.id;
         if(hasTemplate(_loc2_))
         {
            throw new Error("templateID:" + _loc2_ + " 已经存在.");
         }
         ITEM_TEMPLATES_DIC[_loc2_] = param1;
      }
      
      public static function getTemplate(param1:String) : ItemTemplate
      {
         if(!hasTemplate(param1))
         {
            throw new Error("该id:" + param1 + "的模板不存在");
         }
         return ITEM_TEMPLATES_DIC[param1];
      }
      
      public static function hasTemplate(param1:String) : Boolean
      {
         return ITEM_TEMPLATES_DIC[param1] != undefined;
      }
      
      public static function listTempates() : Vector.<ItemTemplate>
      {
         var _loc2_:ItemTemplate = null;
         var _loc1_:Vector.<ItemTemplate> = Vector.<ItemTemplate>([]);
         for each(_loc2_ in ITEM_TEMPLATES_DIC)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public static function listTemplateStrings() : String
      {
         var _loc2_:ItemTemplate = null;
         var _loc1_:String = "";
         for each(_loc2_ in ITEM_TEMPLATES_DIC)
         {
            if(_loc1_)
            {
               _loc1_ += "\n" + _loc2_.toString();
            }
            else
            {
               _loc1_ += _loc2_.toString();
            }
         }
         return _loc1_;
      }
      
      public static function listTemplateID() : Vector.<String>
      {
         var _loc2_:* = undefined;
         var _loc1_:Vector.<String> = Vector.<String>([]);
         for(_loc2_ in ITEM_TEMPLATES_DIC)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public static function numTemplates() : uint
      {
         return listTemplateID().length;
      }
      
      public function get id() : String
      {
         return this._id;
      }
      
      public function get parentTemplate() : Vector.<String>
      {
         return this._superTemplates;
      }
      
      public function hasParentTemplate() : Boolean
      {
         return this.parentTemplate.length > 0;
      }
      
      public function get functions() : Vector.<String>
      {
         var _loc2_:String = null;
         var _loc1_:Vector.<String> = this._functions.slice();
         for each(_loc2_ in this._superTemplates)
         {
            _loc1_ = _loc1_.concat(getTemplate(_loc2_).functions);
         }
         return _loc1_;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function toString() : String
      {
         return "[" + "id:" + this._id + TABLE + "functions:" + this.functions + TABLE + "description:" + this.description + "]";
      }
      
      public function get description() : String
      {
         return this._description;
      }
      
      public function getFunctions() : Vector.<ItemFunction>
      {
         var _loc3_:String = null;
         var _loc1_:Vector.<ItemFunction> = Vector.<ItemFunction>([]);
         var _loc2_:Vector.<String> = this.functions;
         for each(_loc3_ in _loc2_)
         {
            if(_loc1_.indexOf(_loc3_ as ItemFunction) == -1)
            {
               _loc1_.push(ItemFunction.getFunction(_loc3_));
            }
         }
         return _loc1_;
      }
      
      public function printFunctions() : String
      {
         var _loc3_:ItemFunction = null;
         var _loc1_:String = "";
         var _loc2_:Vector.<ItemFunction> = this.getFunctions();
         for each(_loc3_ in _loc2_)
         {
            if(_loc1_ == "")
            {
               _loc1_ += _loc3_;
            }
            else
            {
               _loc1_ += "\n" + _loc3_;
            }
         }
         return _loc1_;
      }
      
      public function getProperties() : Vector.<ItemProperty>
      {
         var itemFunction:ItemFunction = null;
         var filterFun:Function = null;
         filterFun = function(param1:ItemProperty, param2:int, param3:Vector.<ItemProperty>):Boolean
         {
            return param3.indexOf(param1) == param2;
         };
         var vec:Vector.<ItemProperty> = Vector.<ItemProperty>([]);
         var src:Vector.<ItemFunction> = this.getFunctions();
         for each(itemFunction in src)
         {
            vec = vec.concat(itemFunction.getProperties());
         }
         vec = vec.filter(filterFun);
         return vec;
      }
      
      public function printProperties() : String
      {
         var _loc3_:ItemProperty = null;
         var _loc1_:String = "";
         var _loc2_:Vector.<ItemProperty> = this.getProperties();
         for each(_loc3_ in _loc2_)
         {
            if(_loc1_ == "")
            {
               _loc1_ += _loc3_;
            }
            else
            {
               _loc1_ += "\n" + _loc3_;
            }
         }
         return _loc1_;
      }
   }
}

class Multiton
{
   
   public function Multiton()
   {
      super();
   }
}
