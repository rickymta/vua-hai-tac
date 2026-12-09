package equipment.data
{
   import flash.display.MovieClip;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import game.xmlParsers.user.VIPManager;
   
   public class SmeltManager
   {
      
      public static var smeltXMLInfo:XMLList;
      
      public static var smeltTimesArr:Array = [];
      
      public static var smeltBellyInfoArr:Array = [];
      
      public static var smeltArtisanInfoArr:Array = [];
      
      public static var gradeQualityArr:Array = [];
      
      public function SmeltManager()
      {
         super();
      }
      
      public static function smeltXML() : void
      {
         smeltXMLInfo = XmlManager.smeltConf.smelting;
      }
      
      public static function smeltTimes() : void
      {
         var _loc1_:Array = smeltXMLInfo.@levelNum.split(",");
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            smeltTimesArr.push(_loc1_[_loc4_].split("|"));
            _loc4_++;
         }
      }
      
      public static function smeltBellyInfo() : void
      {
         var _loc1_:Array = smeltXMLInfo.@bellyNum.split(",");
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            smeltBellyInfoArr.push(_loc1_[_loc4_].split("|"));
            _loc4_++;
         }
      }
      
      public static function getSmeltBelly(param1:int) : int
      {
         var _loc2_:int = 0;
         if(param1 < smeltBellyInfoArr[0][0])
         {
            _loc2_ = int(smeltBellyInfoArr[0][1]);
         }
         else if(param1 < smeltBellyInfoArr[1][0])
         {
            _loc2_ = int(smeltBellyInfoArr[1][1]);
         }
         else if(param1 < smeltBellyInfoArr[2][0])
         {
            _loc2_ = int(smeltBellyInfoArr[2][1]);
         }
         return _loc2_;
      }
      
      public static function getSmeltGoldType() : Array
      {
         var _loc1_:int = int(MainData.getInstance().userData.vip);
         return VIPManager.instance.getVIPDataByVIP(_loc1_).getSmeltGlodType();
      }
      
      public static function getSmeltNeedGold(param1:int) : int
      {
         var _loc2_:Array = getSmeltGoldType();
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(_loc2_[_loc4_].highProductType == param1)
            {
               return _loc2_[_loc4_].needGold;
            }
            _loc4_++;
         }
         return 0;
      }
      
      public static function getSmeltNum(param1:int) : int
      {
         var _loc2_:int = 0;
         if(param1 < smeltTimesArr[0][0])
         {
            _loc2_ = int(smeltTimesArr[0][1]);
         }
         else if(param1 < smeltTimesArr[1][0])
         {
            _loc2_ = int(smeltTimesArr[1][1]);
         }
         else if(param1 < smeltTimesArr[2][0])
         {
            _loc2_ = int(smeltTimesArr[2][1]);
         }
         return _loc2_;
      }
      
      public static function initArtisonData() : void
      {
         var _loc2_:XML = null;
         var _loc3_:Object = null;
         var _loc1_:XMLList = XmlManager.artisonConf.artificer;
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new Object();
            _loc3_.id = int(_loc2_.@artisonId);
            _loc3_.type = int(_loc2_.@artifsonType);
            _loc3_.name = _loc2_.@artisonName;
            _loc3_.icon = _loc2_.@artisonIcon;
            _loc3_.level = "?";
            _loc3_.staticLevel = int(_loc2_.@artisonLevel);
            _loc3_.openLevel = int(_loc2_.@openLevel);
            smeltArtisanInfoArr.push(_loc3_);
         }
      }
      
      public static function getQualityGrade() : void
      {
         var _loc2_:String = null;
         var _loc3_:Object = null;
         var _loc1_:Array = smeltXMLInfo.@gradeQuality.split(",");
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new Object();
            _loc3_.grade = _loc2_.split("|")[0];
            _loc3_.quality = _loc2_.split("|")[1];
            _loc3_.ringSwf = AssetManager.getMc("GradeQuality" + _loc3_.grade);
            _loc3_.magicSwf = AssetManager.getMc("GradeQuality" + _loc3_.grade);
            gradeQualityArr.push(_loc3_);
         }
      }
      
      public static function getGradeSwf(param1:int, param2:int) : MovieClip
      {
         var _loc3_:Object = null;
         for each(_loc3_ in gradeQualityArr)
         {
            if(_loc3_.grade == param1)
            {
               if(param2 == 1)
               {
                  return _loc3_.ringSwf;
               }
               return _loc3_.magicSwf;
            }
         }
         return null;
      }
      
      public static function getQualityGradeInfo(param1:int, param2:int) : Array
      {
         var _loc4_:MovieClip = null;
         var _loc3_:int = int(gradeQualityArr.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            if(param2 == 1)
            {
               _loc4_ = gradeQualityArr[_loc5_].ringSwf;
               _loc4_.x = 21;
               _loc4_.y = 36;
            }
            else if(param2 == 2)
            {
               _loc4_ = gradeQualityArr[_loc5_].magicSwf;
               _loc4_.x = 21;
               _loc4_.y = 36;
            }
            if(param1 < gradeQualityArr[_loc5_].quality)
            {
               if(_loc5_ == 0)
               {
                  return [_loc4_,0,int(gradeQualityArr[_loc5_].quality),int(gradeQualityArr[_loc5_].grade)];
               }
               return [_loc4_,int(gradeQualityArr[_loc5_ - 1].quality),int(gradeQualityArr[_loc5_].quality),int(gradeQualityArr[_loc5_].grade)];
            }
            _loc5_++;
         }
         return [];
      }
      
      public static function getArtisanColor(param1:int) : String
      {
         switch(param1)
         {
            case 1:
               return "\'#ffffff\'";
            case 2:
               return "\'#00790A\'";
            case 3:
               return "\'#00f6ff\'";
            default:
               return null;
         }
      }
      
      public static function getItemColor(param1:int) : String
      {
         switch(param1)
         {
            case 1:
               return "\'#ffffff\'";
            case 2:
               return "\'#00B000\'";
            case 3:
               return "\'#00A8FF\'";
            case 4:
               return "\'#ffcc00\'";
            case 5:
               return "\'#BB0000\'";
            case 6:
               return "\'#7A00C8\'";
            default:
               return "\'#ffffff\'";
         }
      }
      
      public static function getGradeInfo() : Array
      {
         var _loc5_:XML = null;
         var _loc6_:Object = null;
         var _loc1_:XMLList = XmlManager.smeltIntro.smeltIntro;
         var _loc2_:int = _loc1_.length();
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = _loc1_[_loc4_];
            _loc6_ = {};
            _loc6_.grade = int(_loc5_.@gradeId);
            _loc6_.quality = _loc5_.@quality;
            _loc6_.ringItemArr = _loc5_.@ringDropId.split("|");
            _loc6_.magicItemArr = _loc5_.@magicDropId.split("|");
            _loc3_.push(_loc6_);
            _loc4_++;
         }
         return _loc3_;
      }
   }
}

