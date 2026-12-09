package train
{
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import town.mvc.MapControl;
   import train.map.MapMaster;
   import train.map.SceneCamera;
   import train.map.com.AutoPathText;
   import train.map.com.ClickIcon;
   import train.map.player.MyRole;
   
   public class SceneVars
   {
      
      public static var isFeast:Boolean;
      
      public static var me:MyRole;
      
      public static var scene:MapMaster;
      
      public static var talkMc:MovieClip;
      
      public static var shadowImg:BitmapData;
      
      public static var isMeMove:Boolean;
      
      public static var isSingle:Boolean = false;
      
      public static var camera:SceneCamera = new SceneCamera();
      
      public static var iconClick:ClickIcon = new ClickIcon();
      
      public static var autoPathText:AutoPathText = new AutoPathText();
      
      public static var control:MapControl = new MapControl();
      
      public static var mypetId:String = "";
      
      public static var townId:int = 0;
      
      public static var isHideCdPlayer:Boolean = false;
      
      public function SceneVars()
      {
         super();
      }
   }
}

