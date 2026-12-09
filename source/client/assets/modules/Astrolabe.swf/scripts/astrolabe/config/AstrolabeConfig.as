package astrolabe.config
{
   import flash.geom.Point;
   
   public class AstrolabeConfig
   {
      
      private static var instance:AstrolabeConfig;
      
      public static const MAIN_TRAY_ID:int = 1;
      
      private var _trayMainCoords:Vector.<Point>;
      
      public function AstrolabeConfig()
      {
         super();
         this.initTrayMainCoord();
      }
      
      public static function getInstance() : AstrolabeConfig
      {
         return instance == null ? new AstrolabeConfig() : instance;
      }
      
      public function get trayMainCoords() : Vector.<Point>
      {
         return this._trayMainCoords;
      }
      
      private function initTrayMainCoord() : void
      {
         this._trayMainCoords = Vector.<Point>([new Point(236,111),new Point(310,136),new Point(348,206),new Point(331,277),new Point(276,328),new Point(199,327),new Point(138,280),new Point(122,206),new Point(159,136)]);
      }
   }
}

