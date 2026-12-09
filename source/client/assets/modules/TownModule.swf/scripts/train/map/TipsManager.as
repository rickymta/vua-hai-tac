package train.map
{
   import com.greensock.TweenLite;
   import flash.display.DisplayObject;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import train.SceneVars;
   import train.map.enum.TipsType;
   import train.map.player.HeroRole;
   import util.Globalization;
   
   public class TipsManager
   {
      
      public static var maxY:int = -60;
      
      public static var time:int = 1000;
      
      public function TipsManager()
      {
         super();
      }
      
      public static function showTips(param1:HeroRole, param2:int, param3:int) : void
      {
         var _loc4_:String = "";
         switch(param3)
         {
            case TipsType.experience:
               _loc4_ = StringUtil.substitute(Globalization.getString("town.1"),param2);
         }
         var _loc5_:DisplayObject = makeTxt(_loc4_);
         _loc5_.x = param1.x - _loc5_.width / 2 + 15 >> 0;
         _loc5_.y = param1.y + param1.firePointY - 15 - 20;
         SceneVars.scene.s_prv.addChild(_loc5_);
         start(_loc5_);
      }
      
      public static function start(param1:DisplayObject) : void
      {
         var txt:DisplayObject = param1;
         TweenLite.to(txt,time / 1000,{
            "y":txt.y + maxY,
            "onComplete":function():void
            {
               txt.parent && txt.parent.removeChild(txt);
            }
         });
      }
      
      public static function makeTxt(param1:String) : DisplayObject
      {
         return new Label(param1,TextFormatLib.white_12px);
      }
   }
}

