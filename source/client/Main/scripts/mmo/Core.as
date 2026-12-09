package mmo
{
   import flash.display.Sprite;
   import flash.display.Stage;
   import mmo.ui.control.UISprite;
   import mmo.utils.DataLoader;
   import mmo.utils.FrameCenter;
   import mmo.utils.FrameCenterAdv;
   
   public class Core
   {
      
      public static var mainView:UISprite;
      
      public static var topView:UISprite;
      
      public static var guideView:UISprite;
      
      public static var popContainer:UISprite;
      
      public static var loadingView:Sprite;
      
      public static var frameAdv:FrameCenterAdv;
      
      public static var loadingPanel:*;
      
      public static var controlLoading:*;
      
      public static var loadingScene:*;
      
      public static var tipsXml:XML;
      
      public static var stg:Stage;
      
      public static var cardServer:String;
      
      public static const baseStgW:int = 1260;
      
      public static const baseStgH:int = 660;
      
      public static var stgW:int = 1260;
      
      public static var stgH:int = 660;
      
      public static var absX:int = 630;
      
      public static var absY:int = 330;
      
      public static var frameCenter:FrameCenter = new FrameCenter();
      
      public static var dataLib:DataLoader = new DataLoader();
      
      public function Core()
      {
         super();
      }
   }
}

